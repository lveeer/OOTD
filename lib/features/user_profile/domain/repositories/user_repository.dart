import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

/// 用户仓储接口
abstract class UserRepository {
  /// 获取当前用户
  Future<Either<Failure, UserEntity>> getCurrentUser();

  /// 获取用户资料
  Future<Either<Failure, UserEntity>> getUserProfile(String userId);

  /// 更新用户资料
  Future<Either<Failure, UserEntity>> updateProfile({
    required String userId,
    String? nickname,
    String? avatar,
    String? background,
    String? bio,
  });

  /// 上传头像
  Future<Either<Failure, String>> uploadAvatar(String filePath);

  /// 上传背景图
  Future<Either<Failure, String>> uploadBackground(String filePath);
}
