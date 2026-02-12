import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/discover_repository.dart';

/// 取消关注话题参数
class UnfollowTopicParams extends Equatable {
  final int topicId;

  const UnfollowTopicParams({required this.topicId});

  @override
  List<Object?> get props => [topicId];
}

/// 取消关注话题用例
@injectable
class UnfollowTopic implements UseCase<bool, UnfollowTopicParams> {
  final DiscoverRepository repository;

  UnfollowTopic(this.repository);

  @override
  Future<Either<Failure, bool>> call(UnfollowTopicParams params) {
    return repository.unfollowTopic(params.topicId);
  }
}