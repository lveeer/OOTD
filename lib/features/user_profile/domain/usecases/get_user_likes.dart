import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/user_repository.dart';

/// 获取用户喜欢的帖子列表参数
class GetUserLikesParams extends Equatable {
  final String userId;
  final int page;
  final int size;

  const GetUserLikesParams({
    required this.userId,
    this.page = 1,
    this.size = 20,
  });

  @override
  List<Object?> get props => [userId, page, size];
}

/// 获取用户喜欢的帖子列表用例
@Injectable()
class GetUserLikes extends UseCase<List<Post>, GetUserLikesParams> {
  final UserRepository repository;

  GetUserLikes(this.repository);

  @override
  Future<Either<Failure, List<Post>>> call(GetUserLikesParams params) {
    return repository.getUserLikes(
      userId: params.userId,
      page: params.page,
      size: params.size,
    );
  }
}
