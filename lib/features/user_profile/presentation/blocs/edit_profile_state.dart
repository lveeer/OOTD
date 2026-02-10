part of 'edit_profile_bloc.dart';

/// 编辑资料状态基类
abstract class EditProfileState extends Equatable {
  const EditProfileState();

  @override
  List<Object?> get props => [];
}

/// 初始状态
class EditProfileInitial extends EditProfileState {
  const EditProfileInitial();
}

/// 已加载状态
class EditProfileLoaded extends EditProfileState {
  final UserEntity user;
  final String nickname;
  final String bio;
  final String? avatar;
  final String? background;

  const EditProfileLoaded({
    required this.user,
    required this.nickname,
    required this.bio,
    this.avatar,
    this.background,
  });

  EditProfileLoaded copyWith({
    UserEntity? user,
    String? nickname,
    String? bio,
    String? avatar,
    String? background,
  }) {
    return EditProfileLoaded(
      user: user ?? this.user,
      nickname: nickname ?? this.nickname,
      bio: bio ?? this.bio,
      avatar: avatar ?? this.avatar,
      background: background ?? this.background,
    );
  }

  @override
  List<Object?> get props => [user, nickname, bio, avatar, background];
}

/// 上传中状态
class EditProfileUploading extends EditProfileState {
  final UserEntity user;

  const EditProfileUploading(this.user);

  @override
  List<Object?> get props => [user];
}

/// 保存中状态
class EditProfileSaving extends EditProfileState {
  final UserEntity user;

  const EditProfileSaving(this.user);

  @override
  List<Object?> get props => [user];
}

/// 成功状态
class EditProfileSuccess extends EditProfileState {
  final UserEntity user;

  const EditProfileSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

/// 错误状态
class EditProfileError extends EditProfileState {
  final String message;

  const EditProfileError({required this.message});

  @override
  List<Object?> get props => [message];
}
