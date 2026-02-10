import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/user_repository.dart';

/// 上传背景图用例
@Injectable()
class UploadBackgroundUseCase
    implements UseCase<String, UploadBackgroundParams> {
  final UserRepository repository;

  UploadBackgroundUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(UploadBackgroundParams params) {
    return repository.uploadBackground(params.filePath);
  }
}

/// 上传背景图参数
class UploadBackgroundParams extends Equatable {
  final String filePath;

  const UploadBackgroundParams({required this.filePath});

  @override
  List<Object?> get props => [filePath];
}
