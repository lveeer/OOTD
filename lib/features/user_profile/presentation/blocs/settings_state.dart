part of 'settings_bloc.dart';

/// 设置状态
class SettingsState extends Equatable {
  final bool isLoading;
  final String? errorMessage;

  // 通知设置
  final bool pushNotificationsEnabled;
  final bool messageNotificationsEnabled;
  final bool likeNotificationsEnabled;
  final bool commentNotificationsEnabled;
  final bool followNotificationsEnabled;

  // 隐私设置
  final bool privateAccount;
  final bool showActivityStatus;
  final bool allowTagging;
  final bool allowMentions;
  final bool allowSearchByPhone;
  final bool allowSearchByEmail;

  // 通用设置
  final bool autoPlayVideos;
  final bool dataSaverMode;
  final String language;

  const SettingsState({
    this.isLoading = false,
    this.errorMessage,
    this.pushNotificationsEnabled = true,
    this.messageNotificationsEnabled = true,
    this.likeNotificationsEnabled = true,
    this.commentNotificationsEnabled = true,
    this.followNotificationsEnabled = true,
    this.privateAccount = false,
    this.showActivityStatus = true,
    this.allowTagging = true,
    this.allowMentions = true,
    this.allowSearchByPhone = true,
    this.allowSearchByEmail = true,
    this.autoPlayVideos = true,
    this.dataSaverMode = false,
    this.language = 'zh_CN',
  });

  SettingsState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool? pushNotificationsEnabled,
    bool? messageNotificationsEnabled,
    bool? likeNotificationsEnabled,
    bool? commentNotificationsEnabled,
    bool? followNotificationsEnabled,
    bool? privateAccount,
    bool? showActivityStatus,
    bool? allowTagging,
    bool? allowMentions,
    bool? allowSearchByPhone,
    bool? allowSearchByEmail,
    bool? autoPlayVideos,
    bool? dataSaverMode,
    String? language,
  }) {
    return SettingsState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      pushNotificationsEnabled: pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      messageNotificationsEnabled: messageNotificationsEnabled ?? this.messageNotificationsEnabled,
      likeNotificationsEnabled: likeNotificationsEnabled ?? this.likeNotificationsEnabled,
      commentNotificationsEnabled: commentNotificationsEnabled ?? this.commentNotificationsEnabled,
      followNotificationsEnabled: followNotificationsEnabled ?? this.followNotificationsEnabled,
      privateAccount: privateAccount ?? this.privateAccount,
      showActivityStatus: showActivityStatus ?? this.showActivityStatus,
      allowTagging: allowTagging ?? this.allowTagging,
      allowMentions: allowMentions ?? this.allowMentions,
      allowSearchByPhone: allowSearchByPhone ?? this.allowSearchByPhone,
      allowSearchByEmail: allowSearchByEmail ?? this.allowSearchByEmail,
      autoPlayVideos: autoPlayVideos ?? this.autoPlayVideos,
      dataSaverMode: dataSaverMode ?? this.dataSaverMode,
      language: language ?? this.language,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        errorMessage,
        pushNotificationsEnabled,
        messageNotificationsEnabled,
        likeNotificationsEnabled,
        commentNotificationsEnabled,
        followNotificationsEnabled,
        privateAccount,
        showActivityStatus,
        allowTagging,
        allowMentions,
        allowSearchByPhone,
        allowSearchByEmail,
        autoPlayVideos,
        dataSaverMode,
        language,
      ];
}
