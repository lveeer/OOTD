import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../models/api_response.dart';
import '../errors/exceptions.dart';
import 'dio_client.dart';

/// 基础 API 服务
@injectable
class ApiService {
  final DioClient _dioClient;

  ApiService(this._dioClient);

  /// 处理 API 响应
  Future<T> _handleResponse<T>(
    Response response,
    T Function(dynamic data) parser,
  ) async {
    final apiResponse = ApiResponse.fromJson(
      response.data,
      (json) => json,
    );

    if (!apiResponse.isSuccess) {
      throw ServerException(
        message: apiResponse.message,
        code: apiResponse.code,
      );
    }

    if (apiResponse.data == null) {
      throw ServerException(message: '响应数据为空');
    }

    return parser(apiResponse.data);
  }

  /// 处理分页响应
  Future<T> _handlePaginatedResponse<T>(
    Response response,
    T Function(dynamic data) parser,
  ) async {
    final apiResponse = ApiResponse.fromJson(
      response.data,
      (json) => json,
    );

    if (!apiResponse.isSuccess) {
      throw ServerException(
        message: apiResponse.message,
        code: apiResponse.code,
      );
    }

    if (apiResponse.data == null) {
      throw ServerException(message: '响应数据为空');
    }

    return parser(apiResponse.data);
  }

  /// GET 请求
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) async {
    try {
      final response = await _dioClient.get(
        path,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, parser);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: e.toString());
    }
  }

  /// POST 请求
  Future<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) async {
    try {
      final response = await _dioClient.post(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, parser);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: e.toString());
    }
  }

  /// POST 请求（不需要解析响应数据）
  Future<void> postNoData(
      String path, {
      dynamic data,
      Map<String, dynamic>? queryParameters,
    }) async {
      try {
        final response = await _dioClient.post(
          path,
          data: data,
          queryParameters: queryParameters,
        );
  
        // 检查 HTTP 状态码
        if (response.statusCode != 200 &&
            response.statusCode != 201 &&
            response.statusCode != 204) {
          throw ServerException(
            message: '请求失败: ${response.statusCode}',
            code: response.statusCode,
          );
        }
  
        // 检查响应体中的 code 字段
        if (response.data != null && response.data is Map<String, dynamic>) {
          final code = response.data['code'];
          if (code != null && code != 0) {
            throw ServerException(
              message: response.data['message'] ?? '请求失败',
              code: code,
            );
          }
        }
      } on ServerException {
        rethrow;
      } catch (e) {
        throw UnknownException(message: e.toString());
      }
    }
  /// PUT 请求
  Future<T> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) async {
    try {
      final response = await _dioClient.put(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, parser);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: e.toString());
    }
  }

  /// PUT 请求（不需要解析响应数据）
  Future<void> putNoData(
      String path, {
      dynamic data,
      Map<String, dynamic>? queryParameters,
    }) async {
      try {
        final response = await _dioClient.put(
          path,
          data: data,
          queryParameters: queryParameters,
        );
  
        // 检查 HTTP 状态码
        if (response.statusCode != 200 && response.statusCode != 204) {
          throw ServerException(
            message: '请求失败: ${response.statusCode}',
            code: response.statusCode,
          );
        }
  
        // 检查响应体中的 code 字段
        if (response.data != null && response.data is Map<String, dynamic>) {
          final code = response.data['code'];
          if (code != null && code != 0) {
            throw ServerException(
              message: response.data['message'] ?? '请求失败',
              code: code,
            );
          }
        }
      } on ServerException {
        rethrow;
      } catch (e) {
        throw UnknownException(message: e.toString());
      }
    }
  /// DELETE 请求
  Future<T> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) async {
    try {
      final response = await _dioClient.delete(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      return _handleResponse(response, parser);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: e.toString());
    }
  }

  /// DELETE 请求（不需要解析响应数据）
  Future<void> deleteNoData(
      String path, {
      dynamic data,
      Map<String, dynamic>? queryParameters,
    }) async {
      try {
        final response = await _dioClient.delete(
          path,
          data: data,
          queryParameters: queryParameters,
        );
  
        // 检查 HTTP 状态码
        if (response.statusCode != 200 && response.statusCode != 204) {
          throw ServerException(
            message: '请求失败: ${response.statusCode}',
            code: response.statusCode,
          );
        }
  
        // 检查响应体中的 code 字段
        if (response.data != null && response.data is Map<String, dynamic>) {
          final code = response.data['code'];
          if (code != null && code != 0) {
            throw ServerException(
              message: response.data['message'] ?? '请求失败',
              code: code,
            );
          }
        }
      } on ServerException {
        rethrow;
      } catch (e) {
        throw UnknownException(message: e.toString());
      }
    }

  /// 上传文件
  Future<T> upload<T>(
    String path, {
    required FormData formData,
    required T Function(dynamic data) parser,
  }) async {
    try {
      final response = await _dioClient.post(
        path,
        data: formData,
      );
      return _handleResponse(response, parser);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: e.toString());
    }
  }
}
