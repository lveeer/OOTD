import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../constants/app_constants.dart';
import '../errors/exceptions.dart';
import '../utils/logger.dart';
import '../storage/secure_storage_helper.dart';

@singleton
class DioClient {
  final Dio _dio;
  final SecureStorageHelper _secureStorageHelper;
  bool _isRefreshing = false;
  final List<void Function(String token)> _tokenRefreshCallbacks = [];
  void Function()? _onUnauthorized;

  DioClient(
    @Named('baseUrl') String baseUrl,
    @Named('authToken') String? authToken,
    this._secureStorageHelper,
  ) : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: AppConstants.connectTimeout,
            receiveTimeout: AppConstants.receiveTimeout,
            sendTimeout: AppConstants.sendTimeout,
            headers: {
              'Content-Type': 'application/json',
              if (authToken != null) 'Authorization': 'Bearer $authToken',
            },
          ),
        ) {
    _setupInterceptors();
  }

  void _setupInterceptors() {
    // Token刷新拦截器
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) async {
          final statusCode = error.response?.statusCode;
          final responseData = error.response?.data;
          final errorCode =
              responseData is Map ? responseData['code'] : null;

          // 检查是否需要刷新 token
          // 1. 401 状态码
          // 2. 400 状态码且错误码为 40101（token 无效或过期）
          final needsRefresh = (statusCode == 401) ||
              (statusCode == 400 && errorCode == 40101);

          if (needsRefresh &&
              !_isRefreshing &&
              !_isTokenRefreshEndpoint(error.requestOptions.path)) {
            _isRefreshing = true;
            try {
              final newToken = await _refreshToken();
              if (newToken != null) {
                // 更新当前请求的token
                error.requestOptions.headers['Authorization'] =
                    'Bearer $newToken';
                // 更新 Dio 的默认 token
                updateAuthToken(newToken);
                // 保存新 token
                await _secureStorageHelper.setToken(newToken);
                // 通知所有等待的回调
                for (final callback in _tokenRefreshCallbacks) {
                  callback(newToken);
                }
                _tokenRefreshCallbacks.clear();
                // 重试原请求
                final response = await _dio.fetch(error.requestOptions);
                _isRefreshing = false;
                return handler.resolve(response);
              }
            } catch (e) {
              AppLogger.error('Token刷新失败', error: e);
              // 清除token，引导用户重新登录
              await _clearTokens();
              // 通知应用需要重新登录
              _onUnauthorized?.call();
            } finally {
              _isRefreshing = false;
            }
          }
          return handler.next(error);
        },
      ),
    );

    // 请求拦截器
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        AppLogger.debug('Request: ${options.method} ${options.uri}');
        if (options.data != null) {
          AppLogger.debug('Request Body: ${options.data}');
        }
        if (options.queryParameters.isNotEmpty) {
          AppLogger.debug('Query Parameters: ${options.queryParameters}');
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        AppLogger.debug(
            'Response: ${response.statusCode} ${response.requestOptions.uri}');
        return handler.next(response);
      },
      onError: (error, handler) {
        AppLogger.error('Error: ${error.message}', error: error);
        return handler.next(error);
      },
    ));

    // 日志拦截器
    _dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: true,
      error: true,
      compact: false,
      maxWidth: 120,
    ));
  }

  bool _isTokenRefreshEndpoint(String path) {
    return path.contains('/auth/refresh') || path.contains('/auth/login');
  }

  Future<String?> _refreshToken() async {
    try {
      final refreshToken =
          await _secureStorageHelper.getRefreshToken();
      if (refreshToken == null) {
        AppLogger.warning('没有可用的 RefreshToken');
        return null;
      }

      final response = await _dio.post(
        '/api/v1/auth/refresh',
        data: {'refresh_token': refreshToken},
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200 &&
          response.data is Map &&
          response.data['code'] == 0) {
        final data = response.data['data'];
        if (data is Map && data['access_token'] is String) {
          final newToken = data['access_token'] as String;
          AppLogger.info('Token刷新成功');
          return newToken;
        }
      }
    } catch (e) {
      AppLogger.error('Token刷新请求失败', error: e);
    }
    return null;
  }

  Future<void> _clearTokens() async {
    await _secureStorageHelper.deleteKey(AppConstants.secureTokenKey);
    await _secureStorageHelper.deleteKey(AppConstants.secureRefreshTokenKey);
    updateAuthToken(null);
  }

  Dio get dio => _dio;

  void updateAuthToken(String? token) {
    if (token != null) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      _dio.options.headers.remove('Authorization');
    }
  }

  /// 设置 token 失效时的回调，用于引导用户重新登录
  void setOnUnauthorizedCallback(void Function()? callback) {
    _onUnauthorized = callback;
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(message: '网络连接超时，请检查网络设置');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;
        final message =
            responseData is Map ? responseData['message'] ?? '请求失败' : '请求失败';
        final code = responseData is Map ? responseData['code'] : null;

        // 检查是否有业务错误码
        if (code is int && code != 0 && code != 200) {
          return BusinessException(code: code, message: message);
        }

        switch (statusCode) {
          case 401:
            return UnauthorizedException(message: message);
          case 403:
            return ForbiddenException(message: message);
          case 404:
            return NotFoundException(message: message);
          case 429:
            return TooManyRequestsException(message: message);
          case 500:
          case 502:
          case 503:
            // 优先使用后端返回的具体错误信息
            return ServerException(message: message);
          default:
            return ServerException(message: message);
        }
      case DioExceptionType.cancel:
        return NetworkException(message: '请求已取消');
      case DioExceptionType.connectionError:
        return NetworkException(message: '网络连接失败，请检查网络设置');
      case DioExceptionType.unknown:
        return UnknownException(message: '未知错误，请稍后重试');
      default:
        return UnknownException(message: '未知错误');
    }
  }
}
