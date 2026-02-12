import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/message_entity.dart';
import '../repositories/message_repository.dart';

/// 获取通知列表参数
class GetNotificationsParams extends Equatable {
  final int page;
  final int size;
  final String? type;

  const GetNotificationsParams({
    this.page = 1,
    this.size = 20,
    this.type,
  });

  @override
  List<Object?> get props => [page, size, type];
}

/// 获取通知列表用例
@injectable
class GetNotifications implements UseCase<List<NotificationEntity>, GetNotificationsParams> {
  final MessageRepository repository;

  GetNotifications(this.repository);

  @override
  Future<Either<Failure, List<NotificationEntity>>> call(GetNotificationsParams params) {
    return repository.getNotifications(
      page: params.page,
      size: params.size,
      type: params.type,
    );
  }
}
