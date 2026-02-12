import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/message_repository.dart';

/// 标记会话已读参数
class MarkConversationAsReadParams extends Equatable {
  final String conversationId;

  const MarkConversationAsReadParams({required this.conversationId});

  @override
  List<Object?> get props => [conversationId];
}

/// 标记会话已读用例
@injectable
class MarkConversationAsRead implements UseCase<void, MarkConversationAsReadParams> {
  final MessageRepository repository;

  MarkConversationAsRead(this.repository);

  @override
  Future<Either<Failure, void>> call(MarkConversationAsReadParams params) {
    return repository.markConversationAsRead(conversationId: params.conversationId);
  }
}
