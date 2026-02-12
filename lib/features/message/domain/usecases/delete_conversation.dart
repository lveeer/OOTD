import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/message_repository.dart';

/// 删除会话参数
class DeleteConversationParams extends Equatable {
  final String conversationId;

  const DeleteConversationParams({required this.conversationId});

  @override
  List<Object?> get props => [conversationId];
}

/// 删除会话用例
@injectable
class DeleteConversation implements UseCase<void, DeleteConversationParams> {
  final MessageRepository repository;

  DeleteConversation(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteConversationParams params) {
    return repository.deleteConversation(conversationId: params.conversationId);
  }
}