part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

/// 加载设置
class SettingsLoaded extends SettingsEvent {
  const SettingsLoaded();
}

/// 切换推送通知
class PushNotificationToggled extends SettingsEvent {
  final bool enabled;

  const PushNotificationToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换私信通知
class MessageNotificationToggled extends SettingsEvent {
  final bool enabled;

  const MessageNotificationToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换点赞通知
class LikeNotificationToggled extends SettingsEvent {
  final bool enabled;

  const LikeNotificationToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换评论通知
class CommentNotificationToggled extends SettingsEvent {
  final bool enabled;

  const CommentNotificationToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换关注通知
class FollowNotificationToggled extends SettingsEvent {
  final bool enabled;

  const FollowNotificationToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换私密账号
class PrivateAccountToggled extends SettingsEvent {
  final bool enabled;

  const PrivateAccountToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换在线状态显示
class ShowActivityStatusToggled extends SettingsEvent {
  final bool enabled;

  const ShowActivityStatusToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换允许被标记
class AllowTaggingToggled extends SettingsEvent {
  final bool enabled;

  const AllowTaggingToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换允许被提及
class AllowMentionsToggled extends SettingsEvent {
  final bool enabled;

  const AllowMentionsToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换允许通过手机号搜索
class AllowSearchByPhoneToggled extends SettingsEvent {
  final bool enabled;

  const AllowSearchByPhoneToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换允许通过邮箱搜索
class AllowSearchByEmailToggled extends SettingsEvent {
  final bool enabled;

  const AllowSearchByEmailToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换自动播放视频
class AutoPlayVideosToggled extends SettingsEvent {
  final bool enabled;

  const AutoPlayVideosToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换省流量模式
class DataSaverToggled extends SettingsEvent {
  final bool enabled;

  const DataSaverToggled(this.enabled);

  @override
  List<Object?> get props => [enabled];
}

/// 切换语言
class LanguageChanged extends SettingsEvent {
  final String languageCode;

  const LanguageChanged(this.languageCode);

  @override
  List<Object?> get props => [languageCode];
}
