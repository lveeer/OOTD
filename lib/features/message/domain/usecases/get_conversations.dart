import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/message_entity.dart';
import '../repositories/message_repository.dart';

/// 获取会话列表参数
class GetConversationsParams extends Equatable {
  final int page;
  final int size;

  const GetConversationsParams({
    this.page = 1,
    this.size = 20,
  });

  @override
  List<Object?> get props => [page, size];
}

/// 获取会话列表用例
@injectable
class GetConversations implements UseCase<List<ConversationEntity>, GetConversationsParams> {
  final MessageRepository repository;

  GetConversations(this.repository);

  @override
  Future<Either<Failure, List<ConversationEntity>>> call(GetConversationsParams params) {
    return repository.getConversations(
      page: params.page,
      size: params.size,
    );
  }
}
