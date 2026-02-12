import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/models/post_models.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/user_repository.dart';

/// 获取用户收藏的帖子列表参数
class GetUserCollectionsParams extends Equatable {
  final String userId;
  final int page;
  final int size;

  const GetUserCollectionsParams({
    required this.userId,
    this.page = 1,
    this.size = 20,
  });

  @override
  List<Object?> get props => [userId, page, size];
}

/// 获取用户收藏的帖子列表用例
@Injectable()
class GetUserCollections extends UseCase<List<Post>, GetUserCollectionsParams> {
  final UserRepository repository;

  GetUserCollections(this.repository);

  @override
  Future<Either<Failure, List<Post>>> call(GetUserCollectionsParams params) {
    return repository.getUserCollections(
      userId: params.userId,
      page: params.page,
      size: params.size,
    );
  }
}
