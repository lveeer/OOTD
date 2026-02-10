import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

/// 更新用户资料用例
@Injectable()
class UpdateProfileUseCase implements UseCase<UserEntity, UpdateProfileParams> {
  final UserRepository repository;

  UpdateProfileUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(UpdateProfileParams params) {
    return repository.updateProfile(
      userId: params.userId,
      nickname: params.nickname,
      avatar: params.avatar,
      background: params.background,
      bio: params.bio,
    );
  }
}

/// 更新用户资料参数
class UpdateProfileParams extends Equatable {
  final String userId;
  final String? nickname;
  final String? avatar;
  final String? background;
  final String? bio;

  const UpdateProfileParams({
    required this.userId,
    this.nickname,
    this.avatar,
    this.background,
    this.bio,
  });

  @override
  List<Object?> get props => [userId, nickname, avatar, background, bio];
}
