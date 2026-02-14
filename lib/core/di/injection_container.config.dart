// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:ootd/core/network/api_service.dart' as _i706;
import 'package:ootd/core/network/dio_client.dart' as _i557;
import 'package:ootd/core/storage/secure_storage_helper.dart' as _i887;
import 'package:ootd/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i2;
import 'package:ootd/features/auth/data/repositories/auth_repository_impl.dart'
    as _i701;
import 'package:ootd/features/auth/domain/repositories/auth_repository.dart'
    as _i247;
import 'package:ootd/features/auth/domain/usecases/login_usecase.dart' as _i244;
import 'package:ootd/features/auth/domain/usecases/logout_usecase.dart'
    as _i415;
import 'package:ootd/features/auth/domain/usecases/refresh_token_usecase.dart'
    as _i984;
import 'package:ootd/features/auth/domain/usecases/register_usecase.dart'
    as _i294;
import 'package:ootd/features/auth/domain/usecases/send_sms_code_usecase.dart'
    as _i784;
import 'package:ootd/features/auth/domain/usecases/verify_sms_code_usecase.dart'
    as _i304;
import 'package:ootd/features/discover/data/datasources/discover_remote_data_source.dart'
    as _i600;
import 'package:ootd/features/discover/data/repositories/discover_repository_impl.dart'
    as _i840;
import 'package:ootd/features/discover/domain/repositories/discover_repository.dart'
    as _i746;
import 'package:ootd/features/discover/domain/usecases/follow_topic.dart'
    as _i24;
import 'package:ootd/features/discover/domain/usecases/get_topic_detail.dart'
    as _i951;
import 'package:ootd/features/discover/domain/usecases/get_topics.dart'
    as _i275;
import 'package:ootd/features/discover/domain/usecases/search_topics.dart'
    as _i867;
import 'package:ootd/features/discover/domain/usecases/unfollow_topic.dart'
    as _i52;
import 'package:ootd/features/discover/presentation/blocs/discover_bloc.dart'
    as _i156;
import 'package:ootd/features/feed/data/datasources/feed_remote_data_source.dart'
    as _i343;
import 'package:ootd/features/feed/data/repositories/feed_repository_impl.dart'
    as _i320;
import 'package:ootd/features/feed/domain/repositories/feed_repository.dart'
    as _i699;
import 'package:ootd/features/feed/domain/usecases/get_feed_usecase.dart'
    as _i366;
import 'package:ootd/features/feed/presentation/blocs/feed_bloc.dart' as _i780;
import 'package:ootd/features/message/data/datasources/message_local_datasource.dart'
    as _i499;
import 'package:ootd/features/message/data/datasources/message_remote_data_source.dart'
    as _i64;
import 'package:ootd/features/message/data/datasources/notification_remote_data_source.dart'
    as _i295;
import 'package:ootd/features/message/data/repositories/message_repository_impl.dart'
    as _i683;
import 'package:ootd/features/message/domain/repositories/message_repository.dart'
    as _i27;
import 'package:ootd/features/message/domain/usecases/create_conversation.dart'
    as _i822;
import 'package:ootd/features/message/domain/usecases/delete_conversation.dart'
    as _i130;
import 'package:ootd/features/message/domain/usecases/get_conversation_detail.dart'
    as _i305;
import 'package:ootd/features/message/domain/usecases/get_conversations.dart'
    as _i479;
import 'package:ootd/features/message/domain/usecases/get_messages.dart'
    as _i439;
import 'package:ootd/features/message/domain/usecases/get_notifications.dart'
    as _i328;
import 'package:ootd/features/message/domain/usecases/mark_all_notifications_as_read.dart'
    as _i675;
import 'package:ootd/features/message/domain/usecases/mark_as_read.dart'
    as _i1043;
import 'package:ootd/features/message/domain/usecases/mark_messages_as_read.dart'
    as _i781;
import 'package:ootd/features/message/domain/usecases/mark_notification_as_read.dart'
    as _i1061;
import 'package:ootd/features/message/domain/usecases/pin_conversation.dart'
    as _i86;
import 'package:ootd/features/message/domain/usecases/recall_message.dart'
    as _i867;
import 'package:ootd/features/message/domain/usecases/send_message.dart'
    as _i707;
import 'package:ootd/features/message/presentation/blocs/chat_bloc.dart'
    as _i285;
import 'package:ootd/features/message/presentation/blocs/message_bloc.dart'
    as _i719;
import 'package:ootd/features/message/presentation/blocs/websocket_bloc.dart'
    as _i403;
import 'package:ootd/features/post_detail/data/datasources/post_remote_data_source.dart'
    as _i889;
import 'package:ootd/features/post_detail/data/repositories/post_detail_repository_impl.dart'
    as _i955;
import 'package:ootd/features/post_detail/domain/repositories/post_detail_repository.dart'
    as _i728;
import 'package:ootd/features/post_detail/domain/usecases/collect_post.dart'
    as _i497;
import 'package:ootd/features/post_detail/domain/usecases/create_comment.dart'
    as _i974;
import 'package:ootd/features/post_detail/domain/usecases/follow_user.dart'
    as _i996;
import 'package:ootd/features/post_detail/domain/usecases/get_comments.dart'
    as _i336;
import 'package:ootd/features/post_detail/domain/usecases/get_post_detail.dart'
    as _i93;
import 'package:ootd/features/post_detail/domain/usecases/like_post.dart'
    as _i897;
import 'package:ootd/features/post_detail/domain/usecases/uncollect_post.dart'
    as _i1045;
import 'package:ootd/features/post_detail/domain/usecases/unfollow_user.dart'
    as _i531;
import 'package:ootd/features/post_detail/domain/usecases/unlike_post.dart'
    as _i150;
import 'package:ootd/features/post_detail/presentation/blocs/post_detail_bloc.dart'
    as _i313;
import 'package:ootd/features/post_editor/data/datasources/draft_remote_data_source.dart'
    as _i85;
import 'package:ootd/features/post_editor/data/datasources/post_remote_data_source.dart'
    as _i382;
import 'package:ootd/features/post_editor/data/repositories/post_editor_repository_impl.dart'
    as _i140;
import 'package:ootd/features/post_editor/domain/repositories/post_editor_repository.dart'
    as _i706;
import 'package:ootd/features/post_editor/presentation/blocs/draft_list_bloc.dart'
    as _i311;
import 'package:ootd/features/post_editor/presentation/blocs/post_editor_bloc.dart'
    as _i1006;
import 'package:ootd/features/product_detail/data/datasources/category_remote_data_source.dart'
    as _i278;
import 'package:ootd/features/product_detail/data/datasources/product_remote_data_source.dart'
    as _i915;
import 'package:ootd/features/user_profile/data/datasources/user_remote_data_source.dart'
    as _i261;
import 'package:ootd/features/user_profile/data/repositories/user_repository_impl.dart'
    as _i24;
import 'package:ootd/features/user_profile/domain/repositories/user_repository.dart'
    as _i838;
import 'package:ootd/features/user_profile/domain/usecases/get_followers.dart'
    as _i631;
import 'package:ootd/features/user_profile/domain/usecases/get_following.dart'
    as _i5;
import 'package:ootd/features/user_profile/domain/usecases/get_user_collections.dart'
    as _i355;
import 'package:ootd/features/user_profile/domain/usecases/get_user_likes.dart'
    as _i178;
import 'package:ootd/features/user_profile/domain/usecases/get_user_posts.dart'
    as _i699;
import 'package:ootd/features/user_profile/domain/usecases/get_user_profile.dart'
    as _i878;
import 'package:ootd/features/user_profile/domain/usecases/update_profile_usecase.dart'
    as _i360;
import 'package:ootd/features/user_profile/domain/usecases/upload_avatar_usecase.dart'
    as _i93;
import 'package:ootd/features/user_profile/domain/usecases/upload_background_usecase.dart'
    as _i943;
import 'package:ootd/features/user_profile/presentation/blocs/following_list_bloc.dart'
    as _i1061;
import 'package:ootd/features/user_profile/presentation/blocs/user_detail_bloc.dart'
    as _i432;
import 'package:ootd/features/wallet/data/datasources/analytics_remote_data_source.dart'
    as _i95;
import 'package:ootd/features/wallet/data/datasources/wallet_remote_data_source.dart'
    as _i80;
import 'package:ootd/features/wallet/data/repositories/wallet_repository_impl.dart'
    as _i395;
import 'package:ootd/features/wallet/domain/repositories/wallet_repository.dart'
    as _i539;
import 'package:ootd/features/wallet/domain/usecases/get_wallet_usecase.dart'
    as _i346;
import 'package:ootd/features/wallet/presentation/blocs/wallet_bloc.dart'
    as _i546;
import 'package:ootd/shared/services/notification_service.dart' as _i237;
import 'package:ootd/shared/services/upload_service.dart' as _i81;
import 'package:ootd/shared/services/websocket_service.dart' as _i184;

const String _prod = 'prod';

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i184.WebSocketService>(() => _i184.WebSocketService());
    gh.singleton<_i887.SecureStorageHelper>(() => _i887.SecureStorageHelper());
    gh.singleton<_i237.NotificationService>(() => _i237.NotificationService());
    gh.factory<_i499.MessageLocalDataSource>(
        () => _i499.MessageLocalDataSourceImpl(
              webSocketService: gh<_i184.WebSocketService>(),
              secureStorageHelper: gh<_i887.SecureStorageHelper>(),
            ));
    gh.factory<_i403.WebSocketBloc>(
        () => _i403.WebSocketBloc(gh<_i184.WebSocketService>()));
    gh.singleton<_i557.DioClient>(() => _i557.DioClient(
          gh<String>(instanceName: 'baseUrl'),
          gh<String>(instanceName: 'authToken'),
          gh<_i887.SecureStorageHelper>(),
        ));
    gh.factory<_i706.ApiService>(() => _i706.ApiService(gh<_i557.DioClient>()));
    gh.factory<_i2.AuthRemoteDataSource>(
      () => _i2.AuthRemoteDataSource(gh<_i706.ApiService>()),
      registerFor: {_prod},
    );
    gh.factory<_i81.UploadService>(
        () => _i81.UploadService(gh<_i706.ApiService>()));
    gh.factory<_i382.PostEditorRemoteDataSource>(
        () => _i382.PostEditorRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i85.DraftRemoteDataSource>(
        () => _i85.DraftRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i80.WalletRemoteDataSource>(
        () => _i80.WalletRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i95.AnalyticsRemoteDataSource>(
        () => _i95.AnalyticsRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i600.DiscoverRemoteDataSource>(
        () => _i600.DiscoverRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i915.ProductRemoteDataSource>(
        () => _i915.ProductRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i278.CategoryRemoteDataSource>(
        () => _i278.CategoryRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i295.NotificationRemoteDataSource>(
        () => _i295.NotificationRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i64.MessageRemoteDataSource>(
        () => _i64.MessageRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i261.UserRemoteDataSource>(
        () => _i261.UserRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i343.FeedRemoteDataSource>(
        () => _i343.FeedRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i889.PostRemoteDataSource>(
        () => _i889.PostRemoteDataSource(gh<_i706.ApiService>()));
    gh.factory<_i746.DiscoverRepository>(() =>
        _i840.DiscoverRepositoryImpl(gh<_i600.DiscoverRemoteDataSource>()));
    gh.factory<_i27.MessageRepository>(() => _i683.MessageRepositoryImpl(
          messageRemoteDataSource: gh<_i64.MessageRemoteDataSource>(),
          notificationRemoteDataSource:
              gh<_i295.NotificationRemoteDataSource>(),
        ));
    gh.factory<_i539.WalletRepository>(() => _i395.WalletRepositoryImpl(
          walletRemoteDataSource: gh<_i80.WalletRemoteDataSource>(),
          analyticsRemoteDataSource: gh<_i95.AnalyticsRemoteDataSource>(),
        ));
    gh.factory<_i247.AuthRepository>(() => _i701.AuthRepositoryImpl(
          remoteDataSource: gh<_i2.AuthRemoteDataSource>(),
          secureStorage: gh<_i887.SecureStorageHelper>(),
          dioClient: gh<_i557.DioClient>(),
        ));
    gh.factory<_i1061.MarkNotificationAsRead>(
        () => _i1061.MarkNotificationAsRead(gh<_i27.MessageRepository>()));
    gh.factory<_i867.RecallMessage>(
        () => _i867.RecallMessage(gh<_i27.MessageRepository>()));
    gh.factory<_i822.CreateConversation>(
        () => _i822.CreateConversation(gh<_i27.MessageRepository>()));
    gh.factory<_i439.GetMessages>(
        () => _i439.GetMessages(gh<_i27.MessageRepository>()));
    gh.factory<_i781.MarkMessagesAsRead>(
        () => _i781.MarkMessagesAsRead(gh<_i27.MessageRepository>()));
    gh.factory<_i707.SendMessage>(
        () => _i707.SendMessage(gh<_i27.MessageRepository>()));
    gh.factory<_i675.MarkAllNotificationsAsRead>(
        () => _i675.MarkAllNotificationsAsRead(gh<_i27.MessageRepository>()));
    gh.factory<_i479.GetConversations>(
        () => _i479.GetConversations(gh<_i27.MessageRepository>()));
    gh.factory<_i328.GetNotifications>(
        () => _i328.GetNotifications(gh<_i27.MessageRepository>()));
    gh.factory<_i1043.MarkConversationAsRead>(
        () => _i1043.MarkConversationAsRead(gh<_i27.MessageRepository>()));
    gh.factory<_i305.GetConversationDetail>(
        () => _i305.GetConversationDetail(gh<_i27.MessageRepository>()));
    gh.factory<_i130.DeleteConversation>(
        () => _i130.DeleteConversation(gh<_i27.MessageRepository>()));
    gh.factory<_i86.PinConversation>(
        () => _i86.PinConversation(gh<_i27.MessageRepository>()));
    gh.factory<_i415.LogoutUseCase>(
        () => _i415.LogoutUseCase(gh<_i247.AuthRepository>()));
    gh.factory<_i984.RefreshTokenUseCase>(
        () => _i984.RefreshTokenUseCase(gh<_i247.AuthRepository>()));
    gh.factory<_i304.VerifySmsCodeUseCase>(
        () => _i304.VerifySmsCodeUseCase(gh<_i247.AuthRepository>()));
    gh.factory<_i706.PostEditorRepository>(() => _i140.PostEditorRepositoryImpl(
          draftDataSource: gh<_i85.DraftRemoteDataSource>(),
          postDataSource: gh<_i382.PostEditorRemoteDataSource>(),
          uploadService: gh<_i81.UploadService>(),
        ));
    gh.factory<_i728.PostDetailRepository>(
        () => _i955.PostDetailRepositoryImpl(gh<_i889.PostRemoteDataSource>()));
    gh.factory<_i699.FeedRepository>(
        () => _i320.FeedRepositoryImpl(gh<_i343.FeedRemoteDataSource>()));
    gh.factory<_i838.UserRepository>(() => _i24.UserRepositoryImpl(
          remoteDataSource: gh<_i261.UserRemoteDataSource>(),
          apiService: gh<_i706.ApiService>(),
          uploadService: gh<_i81.UploadService>(),
        ));
    gh.factory<_i360.UpdateProfileUseCase>(
        () => _i360.UpdateProfileUseCase(gh<_i838.UserRepository>()));
    gh.factory<_i5.GetFollowing>(
        () => _i5.GetFollowing(gh<_i838.UserRepository>()));
    gh.factory<_i93.UploadAvatarUseCase>(
        () => _i93.UploadAvatarUseCase(gh<_i838.UserRepository>()));
    gh.factory<_i631.GetFollowers>(
        () => _i631.GetFollowers(gh<_i838.UserRepository>()));
    gh.factory<_i943.UploadBackgroundUseCase>(
        () => _i943.UploadBackgroundUseCase(gh<_i838.UserRepository>()));
    gh.factory<_i878.GetUserProfile>(
        () => _i878.GetUserProfile(gh<_i838.UserRepository>()));
    gh.factory<_i699.GetUserPosts>(
        () => _i699.GetUserPosts(gh<_i838.UserRepository>()));
    gh.factory<_i355.GetUserCollections>(
        () => _i355.GetUserCollections(gh<_i838.UserRepository>()));
    gh.factory<_i178.GetUserLikes>(
        () => _i178.GetUserLikes(gh<_i838.UserRepository>()));
    gh.factory<_i531.UnfollowUser>(
        () => _i531.UnfollowUser(gh<_i728.PostDetailRepository>()));
    gh.factory<_i150.UnlikePost>(
        () => _i150.UnlikePost(gh<_i728.PostDetailRepository>()));
    gh.factory<_i336.GetComments>(
        () => _i336.GetComments(gh<_i728.PostDetailRepository>()));
    gh.factory<_i1045.UncollectPost>(
        () => _i1045.UncollectPost(gh<_i728.PostDetailRepository>()));
    gh.factory<_i93.GetPostDetail>(
        () => _i93.GetPostDetail(gh<_i728.PostDetailRepository>()));
    gh.factory<_i974.CreateComment>(
        () => _i974.CreateComment(gh<_i728.PostDetailRepository>()));
    gh.factory<_i897.LikePost>(
        () => _i897.LikePost(gh<_i728.PostDetailRepository>()));
    gh.factory<_i996.FollowUser>(
        () => _i996.FollowUser(gh<_i728.PostDetailRepository>()));
    gh.factory<_i497.CollectPost>(
        () => _i497.CollectPost(gh<_i728.PostDetailRepository>()));
    gh.factory<_i1061.FollowingListBloc>(() => _i1061.FollowingListBloc(
          getFollowing: gh<_i5.GetFollowing>(),
          getFollowers: gh<_i631.GetFollowers>(),
          followUser: gh<_i996.FollowUser>(),
          unfollowUser: gh<_i531.UnfollowUser>(),
        ));
    gh.factory<_i951.GetTopicDetail>(
        () => _i951.GetTopicDetail(gh<_i746.DiscoverRepository>()));
    gh.factory<_i275.GetTopics>(
        () => _i275.GetTopics(gh<_i746.DiscoverRepository>()));
    gh.factory<_i52.UnfollowTopic>(
        () => _i52.UnfollowTopic(gh<_i746.DiscoverRepository>()));
    gh.factory<_i24.FollowTopic>(
        () => _i24.FollowTopic(gh<_i746.DiscoverRepository>()));
    gh.factory<_i867.SearchTopics>(
        () => _i867.SearchTopics(gh<_i746.DiscoverRepository>()));
    gh.factory<_i432.UserDetailBloc>(() => _i432.UserDetailBloc(
          getUserProfile: gh<_i878.GetUserProfile>(),
          getUserPosts: gh<_i699.GetUserPosts>(),
          getUserLikes: gh<_i178.GetUserLikes>(),
          getUserCollections: gh<_i355.GetUserCollections>(),
          followUser: gh<_i996.FollowUser>(),
          unfollowUser: gh<_i531.UnfollowUser>(),
        ));
    gh.factory<_i719.MessageBloc>(() => _i719.MessageBloc(
          getConversations: gh<_i479.GetConversations>(),
          getNotifications: gh<_i328.GetNotifications>(),
          markConversationAsRead: gh<_i1043.MarkConversationAsRead>(),
          markNotificationAsRead: gh<_i1061.MarkNotificationAsRead>(),
          webSocketService: gh<_i184.WebSocketService>(),
          notificationService: gh<_i237.NotificationService>(),
        ));
    gh.factory<_i1006.PostEditorBloc>(
        () => _i1006.PostEditorBloc(gh<_i706.PostEditorRepository>()));
    gh.factory<_i311.DraftListBloc>(
        () => _i311.DraftListBloc(gh<_i706.PostEditorRepository>()));
    gh.factory<_i285.ChatBloc>(() => _i285.ChatBloc(
          getMessages: gh<_i439.GetMessages>(),
          sendMessage: gh<_i707.SendMessage>(),
          markMessagesAsRead: gh<_i781.MarkMessagesAsRead>(),
          webSocketService: gh<_i184.WebSocketService>(),
        ));
    gh.factory<_i784.SendSmsCodeUseCase>(
        () => _i784.SendSmsCodeUseCase(gh<_i247.AuthRepository>()));
    gh.factory<_i294.RegisterUseCase>(
        () => _i294.RegisterUseCase(gh<_i247.AuthRepository>()));
    gh.factory<_i244.LoginUseCase>(
        () => _i244.LoginUseCase(gh<_i247.AuthRepository>()));
    gh.factory<_i366.GetFeedUseCase>(
        () => _i366.GetFeedUseCase(gh<_i699.FeedRepository>()));
    gh.factory<_i780.FeedBloc>(() => _i780.FeedBloc(
          getFeedUseCase: gh<_i366.GetFeedUseCase>(),
          feedRepository: gh<_i699.FeedRepository>(),
        ));
    gh.factory<_i346.GetWalletUseCase>(
        () => _i346.GetWalletUseCase(gh<_i539.WalletRepository>()));
    gh.factory<_i346.GetCommissionsUseCase>(
        () => _i346.GetCommissionsUseCase(gh<_i539.WalletRepository>()));
    gh.factory<_i346.GetWithdrawalsUseCase>(
        () => _i346.GetWithdrawalsUseCase(gh<_i539.WalletRepository>()));
    gh.factory<_i346.WithdrawUseCase>(
        () => _i346.WithdrawUseCase(gh<_i539.WalletRepository>()));
    gh.factory<_i346.GetGmvTrendUseCase>(
        () => _i346.GetGmvTrendUseCase(gh<_i539.WalletRepository>()));
    gh.factory<_i546.WalletBloc>(() => _i546.WalletBloc(
          getWalletUseCase: gh<_i346.GetWalletUseCase>(),
          getCommissionsUseCase: gh<_i346.GetCommissionsUseCase>(),
          getWithdrawalsUseCase: gh<_i346.GetWithdrawalsUseCase>(),
          withdrawUseCase: gh<_i346.WithdrawUseCase>(),
          getGmvTrendUseCase: gh<_i346.GetGmvTrendUseCase>(),
        ));
    gh.factory<_i313.PostDetailBloc>(() => _i313.PostDetailBloc(
          getPostDetail: gh<_i93.GetPostDetail>(),
          likePost: gh<_i897.LikePost>(),
          unlikePost: gh<_i150.UnlikePost>(),
          collectPost: gh<_i497.CollectPost>(),
          uncollectPost: gh<_i1045.UncollectPost>(),
          followUser: gh<_i996.FollowUser>(),
          unfollowUser: gh<_i531.UnfollowUser>(),
          getComments: gh<_i336.GetComments>(),
          createComment: gh<_i974.CreateComment>(),
        ));
    gh.factory<_i156.DiscoverBloc>(() => _i156.DiscoverBloc(
          gh<_i746.DiscoverRepository>(),
          gh<_i275.GetTopics>(),
          gh<_i951.GetTopicDetail>(),
          gh<_i867.SearchTopics>(),
          gh<_i24.FollowTopic>(),
          gh<_i52.UnfollowTopic>(),
        ));
    return this;
  }
}
