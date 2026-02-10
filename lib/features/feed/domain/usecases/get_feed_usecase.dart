import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/post_entity.dart';
import '../repositories/feed_repository.dart';

/// 获取关注流用例
@injectable
class GetFeedUseCase extends UseCase<List<PostEntity>, GetFeedParams> {
  final FeedRepository repository;

  GetFeedUseCase(this.repository);

  @override
  Future<Either<Failure, List<PostEntity>>> call(GetFeedParams params) {
    return repository.getFeed(
      page: params.page,
      size: params.size,
    );
  }
}

class GetFeedParams {
  final int page;
  final int size;

  GetFeedParams({
    this.page = 1,
    this.size = 20,
  });
}