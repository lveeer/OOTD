import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/post_models.dart';
import '../../../../shared/models/media_file.dart';
import '../../../../shared/models/tag.dart';

/// 帖子编辑器仓库接口
abstract class PostEditorRepository {
  /// 创建帖子
  Future<Either<Failure, Map<String, dynamic>>> createPost({
    required String content,
    required List<MediaFile> images,
    List<Tag> tags,
    List<String> topics,
    String? location,
  });

  /// 保存草稿
  Future<Either<Failure, String>> saveDraft({
    String? content,
    List<MediaFile> images,
    List<Tag> tags,
    List<String> topics,
    String? location,
  });

  /// 上传图片
  Future<Either<Failure, String>> uploadImage(String filePath);
}