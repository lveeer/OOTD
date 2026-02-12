import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/get_post_detail.dart';
import '../../domain/usecases/like_post.dart';
import '../../domain/usecases/unlike_post.dart';
import '../../domain/usecases/collect_post.dart';
import '../../domain/usecases/uncollect_post.dart';
import '../../domain/usecases/follow_user.dart';
import '../../domain/usecases/unfollow_user.dart';
import '../../domain/usecases/get_comments.dart';
import '../../domain/usecases/create_comment.dart';
import 'post_detail_event.dart';
import 'post_detail_state.dart';

/// 帖子详情页 Bloc
@injectable
class PostDetailBloc extends Bloc<PostDetailEvent, PostDetailState> {
  final GetPostDetail getPostDetail;
  final LikePost likePost;
  final UnlikePost unlikePost;
  final CollectPost collectPost;
  final UncollectPost uncollectPost;
  final FollowUser followUser;
  final UnfollowUser unfollowUser;
  final GetComments getComments;
  final CreateComment createComment;

  PostDetailBloc({
    required this.getPostDetail,
    required this.likePost,
    required this.unlikePost,
    required this.collectPost,
    required this.uncollectPost,
    required this.followUser,
    required this.unfollowUser,
    required this.getComments,
    required this.createComment,
  }) : super(const PostDetailInitial()) {
    on<PostDetailLoadRequested>(_onLoadRequested);
    on<PostDetailLikeToggled>(_onLikeToggled);
    on<PostDetailCollectToggled>(_onCollectToggled);
    on<PostDetailFollowToggled>(_onFollowToggled);
    on<PostDetailShareRequested>(_onShareRequested);
    on<PostDetailCommentsLoadRequested>(_onCommentsLoadRequested);
    on<PostDetailCommentSubmitted>(_onCommentSubmitted);
  }

  Future<void> _onLoadRequested(
    PostDetailLoadRequested event,
    Emitter<PostDetailState> emit,
  ) async {
    emit(const PostDetailLoading());

    final result = await getPostDetail(event.postId);

    await result.fold(
      (failure) async =>
          emit(PostDetailError(message: _mapFailureToMessage(failure))),
      (post) async {
        // 加载帖子详情后，自动加载评论列表
        emit(PostDetailLoaded(post: post));

        final commentsResult = await getComments(
          GetCommentsParams(
            postId: post.id,
            page: 1,
            pageSize: 20,
          ),
        );

        commentsResult.fold(
          (failure) => null,
          (comments) => emit(PostDetailLoaded(post: post, comments: comments)),
        );
      },
    );
  }

  Future<void> _onLikeToggled(
    PostDetailLikeToggled event,
    Emitter<PostDetailState> emit,
  ) async {
    if (state is! PostDetailLoaded) return;

    final currentState = state as PostDetailLoaded;
    final post = currentState.post;

    final result =
        post.isLiked ? await unlikePost(post.id) : await likePost(post.id);

    result.fold(
      (failure) =>
          emit(PostDetailError(message: _mapFailureToMessage(failure))),
      (updatedPost) => emit(currentState.copyWith(post: updatedPost)),
    );
  }

  Future<void> _onCollectToggled(
    PostDetailCollectToggled event,
    Emitter<PostDetailState> emit,
  ) async {
    if (state is! PostDetailLoaded) return;

    final currentState = state as PostDetailLoaded;
    final post = currentState.post;

    final result = post.isCollected
        ? await uncollectPost(post.id)
        : await collectPost(post.id);

    result.fold(
      (failure) =>
          emit(PostDetailError(message: _mapFailureToMessage(failure))),
      (updatedPost) => emit(currentState.copyWith(post: updatedPost)),
    );
  }

  Future<void> _onFollowToggled(
    PostDetailFollowToggled event,
    Emitter<PostDetailState> emit,
  ) async {
    if (state is! PostDetailLoaded) return;

    final currentState = state as PostDetailLoaded;
    final post = currentState.post;
    final isCurrentlyFollowing = post.author.isFollowing;

    // 根据当前状态调用关注或取消关注接口
    final result = isCurrentlyFollowing
        ? await unfollowUser(post.author.id)
        : await followUser(post.author.id);

    result.fold(
      (failure) =>
          emit(PostDetailError(message: _mapFailureToMessage(failure))),
      (_) {
        // 更新作者的关注状态
        final updatedAuthor = post.author.copyWith(
          isFollowing: !isCurrentlyFollowing,
        );
        final updatedPost = post.copyWith(author: updatedAuthor);
        emit(currentState.copyWith(post: updatedPost));
      },
    );
  }

  Future<void> _onShareRequested(
    PostDetailShareRequested event,
    Emitter<PostDetailState> emit,
  ) async {
    if (state is! PostDetailLoaded) return;

    // 分享功能暂时只显示提示
    // 实际项目中应该调用分享接口
  }

  Future<void> _onCommentsLoadRequested(
    PostDetailCommentsLoadRequested event,
    Emitter<PostDetailState> emit,
  ) async {
    if (state is! PostDetailLoaded) return;

    final currentState = state as PostDetailLoaded;
    emit(currentState.copyWith(isLoadingComments: true));

    final result = await getComments(
      GetCommentsParams(
        postId: currentState.post.id,
        page: event.page,
        pageSize: event.pageSize,
      ),
    );

    result.fold(
      (failure) => emit(currentState.copyWith(
        isLoadingComments: false,
      )),
      (comments) => emit(currentState.copyWith(
        comments: comments,
        isLoadingComments: false,
      )),
    );
  }

  Future<void> _onCommentSubmitted(
    PostDetailCommentSubmitted event,
    Emitter<PostDetailState> emit,
  ) async {
    if (state is! PostDetailLoaded) return;

    final currentState = state as PostDetailLoaded;
    emit(currentState.copyWith(isSubmittingComment: true));

    final result = await createComment(
      CreateCommentParams(
        postId: currentState.post.id,
        content: event.content,
        replyToUserId: event.replyToCommentId,
      ),
    );

    result.fold(
      (failure) => emit(currentState.copyWith(
        isSubmittingComment: false,
      )),
      (newComment) {
        final updatedComments = [newComment, ...currentState.comments];
        emit(currentState.copyWith(
          comments: updatedComments,
          isSubmittingComment: false,
        ));
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return '服务器错误，请稍后重试';
      case NetworkFailure:
        return '网络连接失败，请检查网络设置';
      default:
        return '发生未知错误';
    }
  }
}
