import 'dart:async';

import 'package:dio/dio.dart';
import 'package:eldersafe_app/core/config/app_config.dart';
import 'package:flutter/foundation.dart';

// الخطأ اللي بيتعرض للمستخدم لو السيرفر مردّش بعد كل المحاولات
class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

// رد السيرفر بعد فك الشكل { status, data }
class ApiResponse {
  final int statusCode;
  final Map<String, dynamic> data; // محتوى حقل data (فاضي لو مفيش)

  const ApiResponse({required this.statusCode, required this.data});

  bool get ok => statusCode >= 200 && statusCode < 300;
}

class ApiClient {
  ApiClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: AppConfig.baseUrl,
                connectTimeout: AppConfig.requestTimeout,
                receiveTimeout: AppConfig.requestTimeout,
                headers: {'Accept': 'application/json'},
                // بنتعامل مع أكواد الحالة بنفسنا (زي 409 = الحادثة اتقفلت)
                validateStatus: (_) => true,
              ),
            );

  final Dio _dio;

  Future<ApiResponse> get(String path, {Map<String, dynamic>? query}) =>
      _send(() => _dio.get<dynamic>(path, queryParameters: query));

  Future<ApiResponse> patch(String path) =>
      _send(() => _dio.patch<dynamic>(path));

  // بيبعت الطلب، ولو السيرفر نايم أو الشبكة وقعت بيعيد المحاولة
  Future<ApiResponse> _send(
    Future<Response<dynamic>> Function() request,
  ) async {
    Object? lastError;

    for (var attempt = 0; attempt <= AppConfig.maxRetries; attempt++) {
      if (attempt > 0) {
        await Future<void>.delayed(AppConfig.retryDelay * attempt);
      }

      try {
        final response = await request();
        final status = response.statusCode ?? 0;

        // السيرفر وهو بيصحى بيرجّع غالبًا 502/503/504: نعيد المحاولة
        if (_isRetryableStatus(status) && attempt < AppConfig.maxRetries) {
          lastError = 'HTTP $status';
          continue;
        }
        return ApiResponse(statusCode: status, data: _unwrap(response.data));
      } on DioException catch (e) {
        lastError = e;
        if (!_isRetryableError(e)) break;
      }
    }

    debugPrint('API request failed: $lastError');
    throw const ApiException('تعذّر الاتصال بالسيرفر. حاول مرة أخرى.');
  }

  bool _isRetryableStatus(int status) =>
      status == 502 || status == 503 || status == 504;

  bool _isRetryableError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        return true;
      default:
        return false;
    }
  }

  // الرد بشكل { status, data }: بنرجّع محتوى data بس
  Map<String, dynamic> _unwrap(dynamic body) {
    if (body is Map) {
      final data = body['data'];
      if (data is Map) return Map<String, dynamic>.from(data);
    }
    return <String, dynamic>{};
  }
}