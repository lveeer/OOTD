import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/user_models.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/user_repository.dart';

/// 获取关注列表参数
class GetFollowingParams {
  final String userId;
  final int page;
  final int size;

  GetFollowingParams({
    required this.userId,
    this.page = 1,
    this.size = 20,
  });
}

/// 获取关注列表用例
@Injectable()
class GetFollowing extends UseCase<PaginatedData<FollowerUser>, GetFollowingParams> {
  final UserRepository repository;

  GetFollowing(this.repository);

  @override
  Future<Either<Failure, PaginatedData<FollowerUser>>> call(GetFollowingParams params) {
    return repository.getFollowing(
      userId: params.userId,
      page: params.page,
      size: params.size,
    );
  }
}