import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:jwt_decode/jwt_decode.dart';

import '../config/app_config.dart';
import '../services/storage_service.dart';
import '../errors/app_exceptions.dart';

class ApiClient {
  static late Dio _dio;
  static String? _accessToken;
  static String? _refreshToken;

  static Future<void> initialize() async {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: Duration(milliseconds: AppConfig.connectTimeout),
        receiveTimeout: Duration(milliseconds: AppConfig.receiveTimeout),
        sendTimeout: Duration(milliseconds: AppConfig.sendTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(_AuthInterceptor());
    _dio.interceptors.add(_ErrorInterceptor());
    
    // Add logger in debug mode
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
      ),
    );

    // Load stored tokens
    await _loadTokens();
  }

  static Future<void> _loadTokens() async {
    _accessToken = await StorageService.getSecure(StorageService.accessTokenKey);
    _refreshToken = await StorageService.getSecure(StorageService.refreshTokenKey);
  }

  static Future<void> setTokens(String accessToken, String refreshToken) async {
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    await StorageService.setSecure(StorageService.accessTokenKey, accessToken);
    await StorageService.setSecure(StorageService.refreshTokenKey, refreshToken);
  }

  static Future<void> clearTokens() async {
    _accessToken = null;
    _refreshToken = null;
    await StorageService.deleteSecure(StorageService.accessTokenKey);
    await StorageService.deleteSecure(StorageService.refreshTokenKey);
  }

  static bool get isAuthenticated => _accessToken != null && !_isTokenExpired(_accessToken!);

  static bool _isTokenExpired(String token) {
    try {
      return Jwt.isExpired(token);
    } catch (e) {
      return true;
    }
  }

  // HTTP Methods
  static Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.patch(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.delete(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  static Future<Response> upload(
    String path,
    FormData formData, {
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
  }) async {
    return await _dio.post(
      path,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
      ),
      onSendProgress: onSendProgress,
      cancelToken: cancelToken,
    );
  }
}

// Auth Interceptor for handling authentication
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (ApiClient._accessToken != null) {
      options.headers['Authorization'] = 'Bearer ${ApiClient._accessToken}';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && ApiClient._refreshToken != null) {
      // Try to refresh token
      try {
        final response = await ApiClient._dio.post(
          '/auth/refresh',
          data: {'refresh_token': ApiClient._refreshToken},
          options: Options(
            headers: {'Authorization': null}, // Remove auth header for refresh
          ),
        );

        final newAccessToken = response.data['access_token'];
        final newRefreshToken = response.data['refresh_token'];
        
        await ApiClient.setTokens(newAccessToken, newRefreshToken);

        // Retry original request with new token
        final originalOptions = err.requestOptions;
        originalOptions.headers['Authorization'] = 'Bearer $newAccessToken';
        
        final retryResponse = await ApiClient._dio.fetch(originalOptions);
        return handler.resolve(retryResponse);
      } catch (refreshError) {
        // Refresh failed, clear tokens and redirect to login
        await ApiClient.clearTokens();
        return handler.next(err);
      }
    }
    
    super.onError(err, handler);
  }
}

// Error Interceptor for handling API errors
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppException exception;
    
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        exception = NetworkException('Connection timeout');
        break;
      case DioExceptionType.badResponse:
        exception = _handleResponseError(err.response!);
        break;
      case DioExceptionType.cancel:
        exception = AppException('Request cancelled');
        break;
      case DioExceptionType.unknown:
        exception = NetworkException('Network error occurred');
        break;
      default:
        exception = AppException('Unknown error occurred');
    }
    
    err.error = exception;
    super.onError(err, handler);
  }

  AppException _handleResponseError(Response response) {
    switch (response.statusCode) {
      case 400:
        return BadRequestException(
          response.data['message'] ?? 'Bad request',
        );
      case 401:
        return UnauthorizedException(
          response.data['message'] ?? 'Unauthorized',
        );
      case 403:
        return ForbiddenException(
          response.data['message'] ?? 'Forbidden',
        );
      case 404:
        return NotFoundException(
          response.data['message'] ?? 'Not found',
        );
      case 422:
        return ValidationException(
          response.data['message'] ?? 'Validation error',
          response.data['errors'],
        );
      case 500:
        return ServerException(
          response.data['message'] ?? 'Internal server error',
        );
      default:
        return AppException(
          response.data['message'] ?? 'Unknown error occurred',
        );
    }
  }
}