import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/storage/hive_helper.dart';

part 'settings_event.dart';
part 'settings_state.dart';

/// 设置 BLoC - 管理应用设置状态
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final HiveHelper _hiveHelper = HiveHelper.instance;

  // Hive Keys
  static const String _keyPushNotifications = 'push_notifications_enabled';
  static const String _keyMessageNotifications = 'message_notifications_enabled';
  static const String _keyLikeNotifications = 'like_notifications_enabled';
  static const String _keyCommentNotifications = 'comment_notifications_enabled';
  static const String _keyFollowNotifications = 'follow_notifications_enabled';
  static const String _keyPrivateAccount = 'private_account';
  static const String _keyShowActivityStatus = 'show_activity_status';
  static const String _keyAllowTagging = 'allow_tagging';
  static const String _keyAllowMentions = 'allow_mentions';
  static const String _keyAllowSearchByPhone = 'allow_search_by_phone';
  static const String _keyAllowSearchByEmail = 'allow_search_by_email';
  static const String _keyAutoPlayVideos = 'auto_play_videos';
  static const String _keyDataSaver = 'data_saver_mode';
  static const String _keyLanguage = 'app_language';

  SettingsBloc() : super(const SettingsState()) {
    on<SettingsLoaded>(_onSettingsLoaded);
    on<PushNotificationToggled>(_onPushNotificationToggled);
    on<MessageNotificationToggled>(_onMessageNotificationToggled);
    on<LikeNotificationToggled>(_onLikeNotificationToggled);
    on<CommentNotificationToggled>(_onCommentNotificationToggled);
    on<FollowNotificationToggled>(_onFollowNotificationToggled);
    on<PrivateAccountToggled>(_onPrivateAccountToggled);
    on<ShowActivityStatusToggled>(_onShowActivityStatusToggled);
    on<AllowTaggingToggled>(_onAllowTaggingToggled);
    on<AllowMentionsToggled>(_onAllowMentionsToggled);
    on<AllowSearchByPhoneToggled>(_onAllowSearchByPhoneToggled);
    on<AllowSearchByEmailToggled>(_onAllowSearchByEmailToggled);
    on<AutoPlayVideosToggled>(_onAutoPlayVideosToggled);
    on<DataSaverToggled>(_onDataSaverToggled);
    on<LanguageChanged>(_onLanguageChanged);
  }

  Future<void> _onSettingsLoaded(
    SettingsLoaded event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    try {
      final pushEnabled = _hiveHelper.getAppValue<bool>(_keyPushNotifications) ?? true;
      final messageEnabled = _hiveHelper.getAppValue<bool>(_keyMessageNotifications) ?? true;
      final likeEnabled = _hiveHelper.getAppValue<bool>(_keyLikeNotifications) ?? true;
      final commentEnabled = _hiveHelper.getAppValue<bool>(_keyCommentNotifications) ?? true;
      final followEnabled = _hiveHelper.getAppValue<bool>(_keyFollowNotifications) ?? true;
      final privateAccount = _hiveHelper.getAppValue<bool>(_keyPrivateAccount) ?? false;
      final showActivity = _hiveHelper.getAppValue<bool>(_keyShowActivityStatus) ?? true;
      final allowTagging = _hiveHelper.getAppValue<bool>(_keyAllowTagging) ?? true;
      final allowMentions = _hiveHelper.getAppValue<bool>(_keyAllowMentions) ?? true;
      final allowSearchByPhone = _hiveHelper.getAppValue<bool>(_keyAllowSearchByPhone) ?? true;
      final allowSearchByEmail = _hiveHelper.getAppValue<bool>(_keyAllowSearchByEmail) ?? true;
      final autoPlayVideos = _hiveHelper.getAppValue<bool>(_keyAutoPlayVideos) ?? true;
      final dataSaver = _hiveHelper.getAppValue<bool>(_keyDataSaver) ?? false;
      final language = _hiveHelper.getAppValue<String>(_keyLanguage) ?? 'zh_CN';

      emit(state.copyWith(
        isLoading: false,
        pushNotificationsEnabled: pushEnabled,
        messageNotificationsEnabled: messageEnabled,
        likeNotificationsEnabled: likeEnabled,
        commentNotificationsEnabled: commentEnabled,
        followNotificationsEnabled: followEnabled,
        privateAccount: privateAccount,
        showActivityStatus: showActivity,
        allowTagging: allowTagging,
        allowMentions: allowMentions,
        allowSearchByPhone: allowSearchByPhone,
        allowSearchByEmail: allowSearchByEmail,
        autoPlayVideos: autoPlayVideos,
        dataSaverMode: dataSaver,
        language: language,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: '加载设置失败: $e',
      ));
    }
  }

  Future<void> _onPushNotificationToggled(
    PushNotificationToggled event,
    Emitter<SettingsState> emit,
  ) async {
    await _hiveHelper.setAppValue(_keyPushNotifications, event.enabled);
    emit(state.copyWith(pushNotificationsEnabled: event.enabled));
  }

  Future<void> _onMessageNotificationToggled(
    MessageNotificationToggled event,
    Emitter<SettingsState> emit,
  ) async {
    await _hiveHelper.setAppValue(_keyMessageNotifications, event.enabled);
    emit(state.copyWith(messageNotificationsEnabled: event.enabled));
  }

  Future<void> _onLikeNotificationToggled(
    LikeNotificationToggled event,
    Emitter<SettingsState> emit,
  ) async {
    await _hiveHelper.setAppValue(_keyLikeNotifications, event.enabled);
    emit(state.copyWith(likeNotificationsEnabled: event.enabled));
  }

  Future<void> _onCommentNotificationToggled(
    CommentNotificationToggled event,
    Emitter<SettingsState> emit,
  ) async {
    await _hiveHelper.setAppValue(_keyCommentNotifications, event.enabled);
    emit(state.copyWith(commentNotificationsEnabled: event.enabled));
  }

  Future<void> _onFollowNotificationToggled(
    FollowNotificationToggled event,
    Emitter<SettingsState> emit,
  ) async {
    await _hiveHelper.setAppValue(_keyFollowNotifications, event.enabled);
    emit(state.copyWith(followNotificationsEnabled: event.enabled));
  }

  Future<void> _onPrivateAccountToggled(
    PrivateAccountToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyPrivateAccount, event.enabled);
      emit(state.copyWith(privateAccount: event.enabled));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }

  Future<void> _onShowActivityStatusToggled(
    ShowActivityStatusToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyShowActivityStatus, event.enabled);
      emit(state.copyWith(showActivityStatus: event.enabled));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }

  Future<void> _onAllowTaggingToggled(
    AllowTaggingToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyAllowTagging, event.enabled);
      emit(state.copyWith(allowTagging: event.enabled));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }

  Future<void> _onAllowMentionsToggled(
    AllowMentionsToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyAllowMentions, event.enabled);
      emit(state.copyWith(allowMentions: event.enabled));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }

  Future<void> _onAllowSearchByPhoneToggled(
    AllowSearchByPhoneToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyAllowSearchByPhone, event.enabled);
      emit(state.copyWith(allowSearchByPhone: event.enabled));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }

  Future<void> _onAllowSearchByEmailToggled(
    AllowSearchByEmailToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyAllowSearchByEmail, event.enabled);
      emit(state.copyWith(allowSearchByEmail: event.enabled));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }

  Future<void> _onAutoPlayVideosToggled(
    AutoPlayVideosToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyAutoPlayVideos, event.enabled);
      emit(state.copyWith(autoPlayVideos: event.enabled));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }

  Future<void> _onDataSaverToggled(
    DataSaverToggled event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyDataSaver, event.enabled);
      emit(state.copyWith(dataSaverMode: event.enabled));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }

  Future<void> _onLanguageChanged(
    LanguageChanged event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _hiveHelper.setAppValue(_keyLanguage, event.languageCode);
      emit(state.copyWith(language: event.languageCode));
    } catch (e) {
      // 静默处理错误，不更新状态
    }
  }
}
