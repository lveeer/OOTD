part of 'edit_profile_bloc.dart';

/// 编辑资料事件基类
abstract class EditProfileEvent extends Equatable {
  const EditProfileEvent();

  @override
  List<Object?> get props => [];
}

/// 加载用户资料事件
class LoadUserProfile extends EditProfileEvent {
  final UserEntity user;

  const LoadUserProfile({required this.user});

  @override
  List<Object?> get props => [user];
}

/// 昵称变更事件
class UpdateNicknameChanged extends EditProfileEvent {
  final String nickname;

  const UpdateNicknameChanged({required this.nickname});

  @override
  List<Object?> get props => [nickname];
}

/// 个人简介变更事件
class UpdateBioChanged extends EditProfileEvent {
  final String bio;

  const UpdateBioChanged({required this.bio});

  @override
  List<Object?> get props => [bio];
}

/// 更新头像事件
class UpdateAvatarRequested extends EditProfileEvent {
  final String filePath;

  const UpdateAvatarRequested({required this.filePath});

  @override
  List<Object?> get props => [filePath];
}

/// 更新背景图事件
class UpdateBackgroundRequested extends EditProfileEvent {
  final String filePath;

  const UpdateBackgroundRequested({required this.filePath});

  @override
  List<Object?> get props => [filePath];
}

/// 保存资料事件
class SaveProfileRequested extends EditProfileEvent {
  const SaveProfileRequested();
}
