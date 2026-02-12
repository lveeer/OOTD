import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/message_entity.dart';
import '../repositories/message_repository.dart';

/// 置顶会话参数
class PinConversationParams extends Equatable {
  final String conversationId;
  final bool isPinned;

  const PinConversationParams({
    required this.conversationId,
    required this.isPinned,
  });

  @override
  List<Object?> get props => [conversationId, isPinned];
}

/// 置顶会话用例
@injectable
class PinConversation implements UseCase<ConversationEntity, PinConversationParams> {
  final MessageRepository repository;

  PinConversation(this.repository);

  @override
  Future<Either<Failure, ConversationEntity>> call(PinConversationParams params) {
    return repository.pinConversation(
      conversationId: params.conversationId,
      isPinned: params.isPinned,
    );
  }
}