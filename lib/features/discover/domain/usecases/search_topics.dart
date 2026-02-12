import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/topic_entity.dart';
import '../repositories/discover_repository.dart';

/// 搜索话题参数
class SearchTopicsParams extends Equatable {
  final String keyword;
  final int page;
  final int size;

  const SearchTopicsParams({
    required this.keyword,
    this.page = 1,
    this.size = 20,
  });

  @override
  List<Object?> get props => [keyword, page, size];
}

/// 搜索话题用例
@injectable
class SearchTopics implements UseCase<List<TopicEntity>, SearchTopicsParams> {
  final DiscoverRepository repository;

  SearchTopics(this.repository);

  @override
  Future<Either<Failure, List<TopicEntity>>> call(SearchTopicsParams params) {
    return repository.searchTopics(
      keyword: params.keyword,
      page: params.page,
      size: params.size,
    );
  }
}