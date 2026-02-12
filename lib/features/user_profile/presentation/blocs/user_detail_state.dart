import 'package:equatable/equatable.dart';
import '../../../../core/models/post_models.dart';
import '../../domain/entities/user_entity.dart';

abstract class UserDetailState extends Equatable {
  const UserDetailState();

  @override
  List<Object?> get props => [];
}

/// 初始状态
class UserDetailInitial extends UserDetailState {
  const UserDetailInitial();
}

/// 加载中
class UserDetailLoading extends UserDetailState {
  const UserDetailLoading();
}

/// 加载成功
class UserDetailLoaded extends UserDetailState {
  final UserEntity user;
  final List<Post> posts;
  final List<Post> likedPosts;
  final List<Post> collectedPosts;
  final bool isLoadingPosts;
  final bool isLoadingLikes;
  final bool isLoadingCollections;
  final String? postsError;
  final String? likesError;
  final String? collectionsError;

  const UserDetailLoaded({
    required this.user,
    this.posts = const [],
    this.likedPosts = const [],
    this.collectedPosts = const [],
    this.isLoadingPosts = false,
    this.isLoadingLikes = false,
    this.isLoadingCollections = false,
    this.postsError,
    this.likesError,
    this.collectionsError,
  });

  UserDetailLoaded copyWith({
    UserEntity? user,
    List<Post>? posts,
    List<Post>? likedPosts,
    List<Post>? collectedPosts,
    bool? isLoadingPosts,
    bool? isLoadingLikes,
    bool? isLoadingCollections,
    String? postsError,
    String? likesError,
    String? collectionsError,
  }) {
    return UserDetailLoaded(
      user: user ?? this.user,
      posts: posts ?? this.posts,
      likedPosts: likedPosts ?? this.likedPosts,
      collectedPosts: collectedPosts ?? this.collectedPosts,
      isLoadingPosts: isLoadingPosts ?? this.isLoadingPosts,
      isLoadingLikes: isLoadingLikes ?? this.isLoadingLikes,
      isLoadingCollections: isLoadingCollections ?? this.isLoadingCollections,
      postsError: postsError,
      likesError: likesError,
      collectionsError: collectionsError,
    );
  }

  @override
  List<Object?> get props => [
        user,
        posts,
        likedPosts,
        collectedPosts,
        isLoadingPosts,
        isLoadingLikes,
        isLoadingCollections,
        postsError,
        likesError,
        collectionsError,
      ];
}

/// 加载失败
class UserDetailError extends UserDetailState {
  final String message;

  const UserDetailError({required this.message});

  @override
  List<Object?> get props => [message];
}