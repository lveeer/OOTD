import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/message_repository.dart';

/// 撤回消息参数
class RecallMessageParams extends Equatable {
  final int messageId;

  const RecallMessageParams({required this.messageId});

  @override
  List<Object?> get props => [messageId];
}

/// 撤回消息用例
@injectable
class RecallMessage implements UseCase<void, RecallMessageParams> {
  final MessageRepository repository;

  RecallMessage(this.repository);

  @override
  Future<Either<Failure, void>> call(RecallMessageParams params) {
    return repository.recallMessage(messageId: params.messageId);
  }
}