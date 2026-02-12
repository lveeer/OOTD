import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/discover_repository.dart';

/// 关注话题参数
class FollowTopicParams extends Equatable {
  final int topicId;

  const FollowTopicParams({required this.topicId});

  @override
  List<Object?> get props => [topicId];
}

/// 关注话题用例
@injectable
class FollowTopic implements UseCase<bool, FollowTopicParams> {
  final DiscoverRepository repository;

  FollowTopic(this.repository);

  @override
  Future<Either<Failure, bool>> call(FollowTopicParams params) {
    return repository.followTopic(params.topicId);
  }
}