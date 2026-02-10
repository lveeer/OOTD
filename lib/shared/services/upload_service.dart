import 'dart:io';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/errors/exceptions.dart';
import '../../core/models/upload_models.dart';
import '../../core/network/api_service.dart';
import '../../core/utils/logger.dart';

/// 上传服务
@injectable
class UploadService {
  final ApiService _apiService;

  UploadService(this._apiService);

  /// 上传单张图片
  Future<UploadImageResponse> uploadImage({
    required File imageFile,
    String? category,
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(imageFile.path),
        if (category != null) 'category': category,
      });

      final response = await _apiService.post(
        ApiEndpoints.uploadImage,
        data: formData,
        parser: (data) => UploadImageResponse.fromJson(data),
      );

      AppLogger.info('Image uploaded successfully: $response');
      return response;
    } catch (e) {
      AppLogger.error('Failed to upload image', tag: 'UploadService', error: e);
      throw UnknownException(message: '上传图片失败');
    }
  }

  /// 上传视频
  Future<UploadVideoResponse> uploadVideo({
    required File videoFile,
    String? category,
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(videoFile.path),
        if (category != null) 'category': category,
      });

      final response = await _apiService.post(
        ApiEndpoints.uploadVideo,
        data: formData,
        parser: (data) => UploadVideoResponse.fromJson(data),
      );

      AppLogger.info('Video uploaded successfully: $response');
      return response;
    } catch (e) {
      AppLogger.error('Failed to upload video', tag: 'UploadService', error: e);
      throw UnknownException(message: '上传视频失败');
    }
  }

  /// 批量上传图片
  Future<BatchUploadResponse> uploadImages({
    required List<File> imageFiles,
    String? category,
  }) async {
    try {
      final formData = FormData.fromMap({
        'files': [
          for (final file in imageFiles)
            await MultipartFile.fromFile(file.path),
        ],
        if (category != null) 'category': category,
      });

      final response = await _apiService.post(
        ApiEndpoints.batchUploadImages,
        data: formData,
        parser: (data) => BatchUploadResponse.fromJson(data),
      );

      AppLogger.info('Batch upload successful: $response');
      return response;
    } catch (e) {
      AppLogger.error('Failed to batch upload images',
          tag: 'UploadService', error: e);
      throw UnknownException(message: '批量上传失败');
    }
  }

  /// 获取上传进度
  Stream<double> getUploadProgress() {
    // 实现上传进度监听
    return const Stream.empty();
  }
}
