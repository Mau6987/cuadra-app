import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/money_story/domain/money_story.dart';

/// The Money Story of the last closed month (spec 006, RF-1 to RF-6).
/// Throws [ApiException] when the call fails.
abstract interface class MoneyStoryRepository {
  /// `GET /v1/money-story`: one story per currency with movements.
  Future<MoneyStoryMonth> latest(CurrencyCatalog catalog);
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioMoneyStoryRepository implements MoneyStoryRepository {
  DioMoneyStoryRepository(this._dio);

  final Dio _dio;

  @override
  Future<MoneyStoryMonth> latest(CurrencyCatalog catalog) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/v1/money-story');
      final body = response.data!;
      final period = body['period'] as String?;
      return MoneyStoryMonth(
        month: period == null ? null : storyMonth(period),
        stories: [
          for (final row
              in (body['items'] as List).cast<Map<String, dynamic>>())
            MoneyStory.fromJson(
              row,
              decimals: catalog.decimalsOf(row['currency'] as String),
            ),
        ],
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final moneyStoryRepositoryProvider = Provider<MoneyStoryRepository>(
  (ref) => DioMoneyStoryRepository(ref.watch(dioProvider)),
);
