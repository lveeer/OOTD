import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/topic_entity.dart';
import '../repositories/discover_repository.dart';

/// 获取话题详情参数
class GetTopicDetailParams extends Equatable {
  final int topicId;

  const GetTopicDetailParams({required this.topicId});

  @override
  List<Object?> get props => [topicId];
}

/// 获取话题详情用例
@injectable
class GetTopicDetail implements UseCase<TopicEntity, GetTopicDetailParams> {
  final DiscoverRepository repository;

  GetTopicDetail(this.repository);

  @override
  Future<Either<Failure, TopicEntity>> call(GetTopicDetailParams params) {
    return repository.getTopicDetail(params.topicId);
  }
}