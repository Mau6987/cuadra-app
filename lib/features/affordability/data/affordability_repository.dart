import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/affordability/domain/affordability.dart';

/// Can I Afford It? (spec 005, RF-10 to RF-18). Throws [ApiException] when
/// the call fails.
abstract interface class AffordabilityRepository {
  /// `POST /v1/affordability-checks`: evaluates [amount] in its own
  /// currency, without saving anything.
  Future<AffordabilityResult> check(Money amount, {String? categoryId});
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioAffordabilityRepository implements AffordabilityRepository {
  DioAffordabilityRepository(this._dio);

  final Dio _dio;

  @override
  Future<AffordabilityResult> check(Money amount, {String? categoryId}) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/affordability-checks',
        data: {
          'amount': amount.toApi(),
          'currency': amount.currency,
          'category_id': categoryId,
        },
      );
      return AffordabilityResult.fromJson(
        response.data!,
        decimals: amount.decimals,
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

final affordabilityRepositoryProvider = Provider<AffordabilityRepository>(
  (ref) => DioAffordabilityRepository(ref.watch(dioProvider)),
);
