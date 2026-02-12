import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/post_detail_repository.dart';

/// 创建评论的参数
class CreateCommentParams {
  final String postId;
  final String content;
  final String? replyToUserId;

  const CreateCommentParams({
    required this.postId,
    required this.content,
    this.replyToUserId,
  });
}

/// 创建评论 UseCase
@Injectable()
class CreateComment implements UseCase<Map<String, dynamic>, CreateCommentParams> {
  final PostDetailRepository repository;

  CreateComment(this.repository);

  @override
  Future<Either<Failure, Map<String, dynamic>>> call(
    CreateCommentParams params,
  ) async {
    return await repository.createComment(
      params.postId,
      params.content,
      replyToUserId: params.replyToUserId,
    );
  }
}