import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/user_repository.dart';

/// 获取用户帖子列表参数
class GetUserPostsParams extends Equatable {
  final String userId;
  final int page;
  final int size;

  const GetUserPostsParams({
    required this.userId,
    this.page = 1,
    this.size = 20,
  });

  @override
  List<Object?> get props => [userId, page, size];
}

/// 获取用户帖子列表用例
@Injectable()
class GetUserPosts extends UseCase<List<Post>, GetUserPostsParams> {
  final UserRepository repository;

  GetUserPosts(this.repository);

  @override
  Future<Either<Failure, List<Post>>> call(GetUserPostsParams params) {
    return repository.getUserPosts(
      userId: params.userId,
      page: params.page,
      size: params.size,
    );
  }
}
