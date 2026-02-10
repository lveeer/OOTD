import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/user_repository.dart';

/// 上传头像用例
@Injectable()
class UploadAvatarUseCase implements UseCase<String, UploadAvatarParams> {
  final UserRepository repository;

  UploadAvatarUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(UploadAvatarParams params) {
    return repository.uploadAvatar(params.filePath);
  }
}

/// 上传头像参数
class UploadAvatarParams extends Equatable {
  final String filePath;

  const UploadAvatarParams({required this.filePath});

  @override
  List<Object?> get props => [filePath];
}
