import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/post_detail_repository.dart';

/// 获取评论列表的参数
class GetCommentsParams {
  final String postId;
  final int page;
  final int pageSize;

  const GetCommentsParams({
    required this.postId,
    this.page = 1,
    this.pageSize = 20,
  });
}

/// 获取评论列表 UseCase
@Injectable()
class GetComments implements UseCase<List<Map<String, dynamic>>, GetCommentsParams> {
  final PostDetailRepository repository;

  GetComments(this.repository);

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> call(
    GetCommentsParams params,
  ) async {
    return await repository.getComments(
      params.postId,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}