import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/api_response.dart';
import '../../../../core/models/user_models.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/user_repository.dart';

/// 获取粉丝列表参数
class GetFollowersParams {
  final String userId;
  final int page;
  final int size;

  GetFollowersParams({
    required this.userId,
    this.page = 1,
    this.size = 20,
  });
}

/// 获取粉丝列表用例
@Injectable()
class GetFollowers extends UseCase<PaginatedData<FollowerUser>, GetFollowersParams> {
  final UserRepository repository;

  GetFollowers(this.repository);

  @override
  Future<Either<Failure, PaginatedData<FollowerUser>>> call(GetFollowersParams params) {
    return repository.getFollowers(
      userId: params.userId,
      page: params.page,
      size: params.size,
    );
  }
}