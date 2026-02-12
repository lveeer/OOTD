import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/message_entity.dart';
import '../repositories/message_repository.dart';

/// 获取会话详情参数
class GetConversationDetailParams extends Equatable {
  final String conversationId;

  const GetConversationDetailParams({required this.conversationId});

  @override
  List<Object?> get props => [conversationId];
}

/// 获取会话详情用例
@injectable
class GetConversationDetail implements UseCase<ConversationEntity, GetConversationDetailParams> {
  final MessageRepository repository;

  GetConversationDetail(this.repository);

  @override
  Future<Either<Failure, ConversationEntity>> call(GetConversationDetailParams params) {
    return repository.getConversationDetail(conversationId: params.conversationId);
  }
}