import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/app_config.dart';
import '../storage/secure_storage.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ApiClient();
  ref.onDispose(() => client.dispose());
  return client;
});

class ApiClient {
  late final Dio _dio;
  final SecureStorage _secureStorage = SecureStorage();

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: '${AppConfig.baseUrl}${AppConfig.apiPrefix}',
        connectTimeout: Duration(milliseconds: AppConfig.connectTimeout),
        receiveTimeout: Duration(milliseconds: AppConfig.receiveTimeout),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    _dio.interceptors.addAll([
      _AuthInterceptor(_secureStorage, _dio),
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ),
      _ErrorInterceptor(),
    ]);
  }

  // --- GET ---
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  // --- POST ---
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  // --- PUT ---
  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  // --- PATCH ---
  Future<Response> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _dio.patch(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  // --- DELETE ---
  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _dio.delete(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  // --- UPLOAD (Multipart) ---
  Future<Response> upload(
    String path, {
    required FormData data,
    void Function(int, int)? onSendProgress,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return _dio.post(
      path,
      data: data,
      options: options ??
          Options(headers: {'Content-Type': 'multipart/form-data'}),
      onSendProgress: onSendProgress,
      cancelToken: cancelToken,
    );
  }

  // --- Token Management ---
  Future<void> setToken(String token) async {
    await _secureStorage.saveAccessToken(token);
  }

  Future<String?> getToken() async {
    return _secureStorage.getAccessToken();
  }

  Future<void> clearToken() async {
    await _secureStorage.clearAll();
  }

  Future<bool> checkConnection() async {
    try {
      await Dio().get(
        '${AppConfig.baseUrl}/users',
        options: Options(
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 5),
          validateStatus: (_) => true,
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  void dispose() {
    _dio.close();
  }

  Dio get dio => _dio;
}

// Auth interceptor
class _AuthInterceptor extends Interceptor {
  final SecureStorage _secureStorage;
  final Dio _dio;

  _AuthInterceptor(this._secureStorage, this._dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _secureStorage.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      final refreshToken = await _secureStorage.getRefreshToken();
      if (refreshToken != null) {
        try {
          final response = await _dio.post(
            '${AppConfig.apiPrefix}/auth/refresh-token',
            data: {'refreshToken': refreshToken},
          );
          if (response.statusCode == 200) {
            final newToken = response.data['accessToken'] as String?;
            final newRefreshToken = response.data['refreshToken'] as String?;
            if (newToken == null || newRefreshToken == null) return handler.next(err);
            await _secureStorage.saveAccessToken(newToken);
            await _secureStorage.saveRefreshToken(newRefreshToken);

            err.requestOptions.headers['Authorization'] = 'Bearer $newToken';
            final retryResponse = await _dio.fetch(err.requestOptions);
            handler.resolve(retryResponse);
            return;
          }
        } catch (_) {
          await _secureStorage.clearAll();
        }
      }
    }
    handler.next(err);
  }
}

// Error interceptor
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final errorMessage = _mapError(err);
    final newErr = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      message: errorMessage,
      error: errorMessage,
    );
    handler.next(newErr);
  }

  String _mapError(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        return 'انتهت مهلة الاتصال';
      case DioExceptionType.sendTimeout:
        return 'انتهت مهلة الإرسال';
      case DioExceptionType.receiveTimeout:
        return 'انتهت مهلة الاستلام';
      case DioExceptionType.connectionError:
        return 'لا يوجد اتصال بالإنترنت';
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        final message = err.response?.data?['message'];
        if (message is String) return message;
        if (message is List) return (message).join('\n');
        switch (statusCode) {
          case 400:
            return 'طلب غير صحيح';
          case 401:
            return 'غير مصرح به';
          case 403:
            return 'ليس لديك صلاحية';
          case 404:
            return 'غير موجود';
          case 409:
            return 'تعارض في البيانات';
          case 422:
            return 'بيانات غير صالحة';
          case 429:
            return 'طلبات كثيرة جداً';
          case 500:
            return 'خطأ في الخادم';
          default:
            return 'حدث خطأ غير متوقع';
        }
      case DioExceptionType.cancel:
        return 'تم إلغاء الطلب';
      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}
