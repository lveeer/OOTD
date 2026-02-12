import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/message_repository.dart';

/// 标记所有通知已读用例
@injectable
class MarkAllNotificationsAsRead implements UseCase<void, NoParams> {
  final MessageRepository repository;

  MarkAllNotificationsAsRead(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.markAllNotificationsAsRead();
  }
}