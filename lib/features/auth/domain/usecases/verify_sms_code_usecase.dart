import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

/// 验证短信验证码用例参数
class VerifySmsCodeParams {
  final String phone;
  final String code;
  final String type;

  const VerifySmsCodeParams({
    required this.phone,
    required this.code,
    required this.type,
  });
}

/// 验证短信验证码用例
@injectable
class VerifySmsCodeUseCase
    implements UseCase<bool, VerifySmsCodeParams> {
  final AuthRepository _repository;

  VerifySmsCodeUseCase(this._repository);

  @override
  Future<Either<Failure, bool>> call(VerifySmsCodeParams params) {
    return _repository.verifySmsCode(
      phone: params.phone,
      code: params.code,
    );
  }
}