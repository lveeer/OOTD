import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/draft_models.dart';
import '../../../../core/models/post_models.dart';
import '../../../../shared/models/media_file.dart';
import '../../../../shared/models/tag.dart';
import '../../../../shared/services/upload_service.dart';
import '../datasources/draft_remote_data_source.dart';
import '../datasources/post_remote_data_source.dart';
import '../../domain/repositories/post_editor_repository.dart';

/// 帖子编辑器仓库实现
@Injectable(as: PostEditorRepository)
class PostEditorRepositoryImpl implements PostEditorRepository {
  final DraftRemoteDataSource draftDataSource;
  final PostEditorRemoteDataSource postDataSource;
  final UploadService uploadService;

  PostEditorRepositoryImpl({
    required this.draftDataSource,
    required this.postDataSource,
    required this.uploadService,
  });

  @override
  Future<Either<Failure, Map<String, dynamic>>> createPost({
    required String content,
    required List<MediaFile> images,
    List<Tag> tags = const [],
    List<String> topics = const [],
    String? location,
  }) async {
    try {
      // 上传所有图片
      final imageUrls = <String>[];
      for (final image in images) {
        if (image.path.isNotEmpty) {
          final file = File(image.path);
          final response = await uploadService.uploadImage(
            imageFile: file,
            category: 'post',
          );
          imageUrls.add(response.url);
        } else if (image.url?.isNotEmpty ?? false) {
          imageUrls.add(image.url!);
        }
      }

      // 创建帖子
      final post = await postDataSource.createPost(
        content: content,
        images: imageUrls,
        topics: topics,
        location: location,
      );

      // 验证返回的帖子数据
      if (post.id == 0) {
        throw ServerException(
          message: '发贴失败：后端返回了无效的帖子ID，请检查后端服务',
          code: 500,
        );
      }

      // TODO: 处理商品标签
      // 如果有 tags，需要调用 API 添加商品标签

      return Right({
        'postId': post.id.toString(),
        'status': 'success',
      });
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> saveDraft({
    String? content,
    List<MediaFile> images = const [],
    List<Tag> tags = const [],
    List<String> topics = const [],
    String? location,
  }) async {
    try {
      // 上传图片并获取 URL
      final imageUrls = <String>[];
      for (final image in images) {
        if (image.path.isNotEmpty) {
          final file = File(image.path);
          final response = await uploadService.uploadImage(
            imageFile: file,
            category: 'draft',
          );
          imageUrls.add(response.url);
        } else if (image.url?.isNotEmpty ?? false) {
          imageUrls.add(image.url!);
        }
      }

      // 保存草稿
      final draft = await draftDataSource.saveDraft(
        content: content,
        images: imageUrls,
        topics: topics,
        location: location,
      );

      return Right(draft.id);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> uploadImage(String filePath) async {
    try {
      final file = File(filePath);
      final response = await uploadService.uploadImage(
        imageFile: file,
        category: 'post',
      );
      return Right(response.url);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Draft>>> getDrafts({
    int page = 1,
    int size = 20,
  }) async {
    try {
      final response = await draftDataSource.getDrafts(page: page, size: size);
      return Right(response.drafts.cast<Draft>());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Draft>> getDraft(String draftId) async {
    try {
      final draft = await draftDataSource.getDraft(int.parse(draftId));
      return Right(draft);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDraft(String draftId) async {
    try {
      await draftDataSource.deleteDraft(int.parse(draftId));
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }
}