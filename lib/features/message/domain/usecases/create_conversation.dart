import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/message_entity.dart';
import '../repositories/message_repository.dart';

/// 创建会话参数
class CreateConversationParams extends Equatable {
  final String otherUserId;

  const CreateConversationParams({required this.otherUserId});

  @override
  List<Object?> get props => [otherUserId];
}

/// 创建会话用例
@injectable
class CreateConversation implements UseCase<ConversationEntity, CreateConversationParams> {
  final MessageRepository repository;

  CreateConversation(this.repository);

  @override
  Future<Either<Failure, ConversationEntity>> call(CreateConversationParams params) {
    return repository.createConversation(otherUserId: params.otherUserId);
  }
}