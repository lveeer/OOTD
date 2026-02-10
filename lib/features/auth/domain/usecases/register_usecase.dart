import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@injectable
class RegisterUseCase implements UseCase<UserEntity, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(RegisterParams params) {
    return repository.register(
      phone: params.phone,
      smsCode: params.smsCode,
      nickname: params.nickname,
    );
  }
}

class RegisterParams {
  final String phone;
  final String smsCode;
  final String nickname;

  RegisterParams({
    required this.phone,
    required this.smsCode,
    required this.nickname,
  });
}
