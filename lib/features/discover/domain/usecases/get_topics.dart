import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/topic_entity.dart';
import '../repositories/discover_repository.dart';

/// 获取话题列表参数
class GetTopicsParams extends Equatable {
  final int page;
  final int size;

  const GetTopicsParams({
    this.page = 1,
    this.size = 20,
  });

  @override
  List<Object?> get props => [page, size];
}

/// 获取话题列表用例
@injectable
class GetTopics implements UseCase<List<TopicEntity>, GetTopicsParams> {
  final DiscoverRepository repository;

  GetTopics(this.repository);

  @override
  Future<Either<Failure, List<TopicEntity>>> call(GetTopicsParams params) {
    return repository.getTopics(
      page: params.page,
      size: params.size,
    );
  }
}