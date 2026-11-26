import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/forecast/data/forecast_repository.dart';
import 'package:moneymap_app/features/what_if/domain/what_if.dart';
import 'package:moneymap_app/features/what_if/domain/what_if_base.dart';

/// What If? (backend spec 009, RF-12 to RF-16 and RF-20 to RF-23). Throws
/// [ApiException] when the call fails.
abstract interface class WhatIfRepository {
  /// `POST /v1/what-if`: one or two [changes] in [currency], without
  /// saving anything.
  Future<WhatIfResult> simulate(
    String currency,
    List<WhatIfChange> changes, {
    required int decimals,
  });

  /// `GET /v1/what-if/baseline`: the income, expenses and goals of a period,
  /// a currency and, optionally, one account. The sliders start from here.
  Future<WhatIfBase> baseline({
    required String currency,
    required WhatIfPeriod period,
    required String? accountId,
    required int decimals,
  });
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioWhatIfRepository implements WhatIfRepository {
  DioWhatIfRepository(this._dio);

  final Dio _dio;

  @override
  Future<WhatIfResult> simulate(
    String currency,
    List<WhatIfChange> changes, {
    required int decimals,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/what-if',
        data: {
          'currency': currency,
          'changes': [for (final change in changes) change.toJson()],
        },
      );
      return WhatIfResult.fromJson(response.data!, decimals: decimals);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<WhatIfBase> baseline({
    required String currency,
    required WhatIfPeriod period,
    required String? accountId,
    required int decimals,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/v1/what-if/baseline',
        queryParameters: {
          'currency': currency,
          'period_type': period.api,
          'account_id': ?accountId,
        },
      );
      return WhatIfBase.fromJson(response.data!, decimals: decimals);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// [WhatIfRepository] for the demo mode, over the demo's Safe to Spend
/// (Bs 4.200, Bs 300 a month to "Fondo de emergencia" and Bs 500 of
/// planned savings) and the demo Forecast. The API's rules, done here only
/// for the made-up numbers.
class DemoWhatIfRepository implements WhatIfRepository {
  const DemoWhatIfRepository();

  static const _safeToSpend = {'BOB': '4200.00', 'USD': '350.00'};
  static const _plannedSavings = {'BOB': '500.00'};

  /// The demo goals: id, name, currency, left to save, monthly.
  static const _goals = [
    ('g1', 'Fondo de emergencia', 'BOB', '2500.00', '300.00'),
    ('g2', 'Laptop nueva', 'USD', '750.00', '0.00'),
  ];

  @override
  Future<WhatIfResult> simulate(
    String currency,
    List<WhatIfChange> changes, {
    required int decimals,
  }) async {
    Decimal parse(String? text) => Decimal.parse(text ?? '0');
    String text(Decimal value) => value.toStringAsFixed(decimals);
    final goals = _goals.where((g) => g.$3 == currency).toList();
    final savings = parse(_plannedSavings[currency]);

    var cash = Decimal.zero; // A month of what comes in or goes out.
    var saved = Decimal.zero; // A month of what goes to goals.
    var savingsAfter = savings;
    final monthly = {for (final g in goals) g.$1: parse(g.$5)};
    for (final change in changes) {
      final value = change.lowers
          ? -change.amount.amount
          : change.amount.amount;
      switch (change.kind) {
        case WhatIfKind.income:
          cash += value;
        case WhatIfKind.recurringExpense:
          cash -= value;
        case WhatIfKind.goalContribution:
          final before = monthly[change.goalId];
          if (before == null) throw const ApiException(ApiException.notFound);
          saved += value - before;
          monthly[change.goalId!] = value;
        case WhatIfKind.plannedSavings:
          savingsAfter = value;
      }
    }

    final safe = parse(_safeToSpend[currency]);
    final safeAfter = safe + cash - saved - (savingsAfter - savings);
    // Not enough: the lowest priority goal gives up its contribution first.
    if (safeAfter < Decimal.zero) {
      var missing = -safeAfter;
      for (final g in goals.reversed) {
        final cut = monthly[g.$1]! < missing ? monthly[g.$1]! : missing;
        monthly[g.$1] = monthly[g.$1]! - cut;
        missing -= cut;
      }
    }

    final today = DemoForecastRepository.today;
    final base = await const DemoForecastRepository().forecast(
      currency,
      decimals: decimals,
    );
    String? date(String left, Decimal pace) {
      if (pace <= Decimal.zero) return null;
      final months = (parse(left) / pace)
          .toDecimal(scaleOnInfinitePrecision: 4)
          .ceil()
          .toBigInt()
          .toInt();
      return _day(DateTime(today.year, today.month + months, today.day));
    }

    int months(String? from, String? to) {
      final a = DateTime.parse(from!);
      final b = DateTime.parse(to!);
      return (b.year - a.year) * 12 + b.month - a.month;
    }

    final points = [
      for (final p in base.points)
        (p, p.balance.amount + (cash - saved) * Decimal.fromInt(p.days ~/ 30)),
    ];
    String? negative(Iterable<Decimal> balances) {
      for (final (i, balance) in balances.indexed) {
        if (balance < Decimal.zero) {
          return _day(today.add(Duration(days: 30 * i + 15)));
        }
      }
      return null;
    }

    return WhatIfResult.fromJson({
      'currency': currency,
      'safe_to_spend': text(safe),
      'safe_to_spend_after': text(safeAfter),
      'goals': [
        for (final g in goals)
          () {
            final before = date(g.$4, parse(g.$5));
            final after = date(g.$4, monthly[g.$1]!);
            return {
              'goal_id': g.$1,
              'name': g.$2,
              'estimated_completion': before,
              'estimated_completion_after': after,
              'delay_months': before == null || after == null
                  ? null
                  : months(before, after),
            };
          }(),
      ],
      'forecast': [
        for (final (p, after) in points)
          {
            'days': p.days,
            'on': _day(p.on),
            'balance': p.balance.toApi(),
            'balance_after': text(after),
          },
      ],
      'goes_negative_on': negative(base.points.map((p) => p.balance.amount)),
      'goes_negative_on_after': negative(points.map((p) => p.$2)),
      'assumptions': {
        'period_starts_on': '2026-10-01',
        'period_ends_on': '2026-10-31',
        'monthly_savings': text(savings),
        'monthly_savings_after': text(savingsAfter),
      },
    }, decimals: decimals);
  }

  @override
  Future<WhatIfBase> baseline({
    required String currency,
    required WhatIfPeriod period,
    required String? accountId,
    required int decimals,
  }) async {
    final factor =
        (Decimal.fromInt(12) / Decimal.fromInt(period.periodsPerYear))
            .toDecimal(scaleOnInfinitePrecision: 6);
    final scale = accountId == null ? factor : factor * Decimal.parse('0.5');
    String at(String monthly) => (Decimal.parse(monthly) * scale)
        .round(scale: decimals)
        .toStringAsFixed(decimals);
    Map<String, String> category(String id, String name, String group) => {
      'category_id': id,
      'name': name,
      'group': group,
    };
    final now = DateTime.now();
    final usd = currency == 'USD';
    return WhatIfBase.fromJson({
      'currency': currency,
      'period_type': period.api,
      'periods_per_year': period.periodsPerYear,
      'period_starts_on': _day(DateTime(now.year, now.month)),
      'period_ends_on': _day(DateTime(now.year, now.month + 1, 0)),
      'account_id': accountId,
      'income': usd
          ? [
              {
                ...category('demo-income-salary', 'Salario', 'income'),
                'amount': at('800.00'),
              },
            ]
          : [
              {
                ...category('demo-income-salary', 'Salario', 'income'),
                'amount': at('12000.00'),
              },
              {
                ...category('demo-income-sales', 'Ventas', 'income'),
                'amount': at('1500.00'),
              },
              {
                ...category('demo-income-interest', 'Intereses', 'income'),
                'amount': at('300.00'),
              },
              {
                ...category('demo-income-gifts', 'Regalos', 'income'),
                'amount': at('200.00'),
              },
            ],
      'expenses': usd
          ? [
              {
                ...category('demo-expense-food', 'Comida', 'needs'),
                'amount': at('200.00'),
              },
            ]
          : [
              {
                ...category('demo-expense-home', 'Vivienda', 'needs'),
                'amount': at('2500.00'),
              },
              {
                ...category('demo-expense-leisure', 'Ocio', 'lifestyle'),
                'amount': at('1500.00'),
              },
              {
                ...category('demo-expense-food', 'Comida', 'needs'),
                'amount': at('1000.00'),
              },
              {
                ...category('demo-expense-transport', 'Transporte', 'needs'),
                'amount': at('300.00'),
              },
              {
                ...category('demo-expense-subs', 'Suscripciones', 'lifestyle'),
                'amount': at('250.00'),
              },
            ],
      'goals': usd
          ? const <Map<String, String>>[]
          : [
              {
                'goal_id': 'g1',
                'name': 'Fondo de emergencia',
                'target_amount': Decimal.parse('10000.00')
                    .toStringAsFixed(decimals),
                'current_amount': Decimal.parse('2500.00')
                    .toStringAsFixed(decimals),
                'monthly_contribution': Decimal.parse('500.00')
                    .toStringAsFixed(decimals),
                'period_contribution': at('500.00'),
              },
              {
                'goal_id': 'g2',
                'name': 'Carro',
                'target_amount': Decimal.parse('20000.00')
                    .toStringAsFixed(decimals),
                'current_amount': Decimal.parse('4000.00')
                    .toStringAsFixed(decimals),
                'monthly_contribution': Decimal.parse('300.00')
                    .toStringAsFixed(decimals),
                'period_contribution': at('300.00'),
              },
            ],
    }, decimals: decimals);
  }

  static String _day(DateTime day) => day.toIso8601String().substring(0, 10);
}

final whatIfRepositoryProvider = Provider<WhatIfRepository>(
  (ref) => DioWhatIfRepository(ref.watch(dioProvider)),
);
