import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/message_repository.dart';

class MarkMessagesAsReadParams extends Equatable {
  final String conversationId;

  const MarkMessagesAsReadParams({required this.conversationId});

  @override
  List<Object?> get props => [conversationId];
}

@injectable
class MarkMessagesAsRead implements UseCase<void, MarkMessagesAsReadParams> {
  final MessageRepository repository;

  MarkMessagesAsRead(this.repository);

  @override
  Future<Either<Failure, void>> call(
    MarkMessagesAsReadParams params,
  ) async {
    return repository.markConversationAsRead(
      conversationId: params.conversationId,
    );
  }
}
