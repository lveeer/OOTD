import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import '../../domain/usecases/upload_avatar_usecase.dart';
import '../../domain/usecases/upload_background_usecase.dart';

part 'edit_profile_event.dart';
part 'edit_profile_state.dart';

/// 编辑资料 Bloc
class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  final UpdateProfileUseCase updateProfileUseCase;
  final UploadAvatarUseCase uploadAvatarUseCase;
  final UploadBackgroundUseCase uploadBackgroundUseCase;

  EditProfileBloc({
    required this.updateProfileUseCase,
    required this.uploadAvatarUseCase,
    required this.uploadBackgroundUseCase,
  }) : super(const EditProfileInitial()) {
    on<LoadUserProfile>(_onLoadUserProfile);
    on<UpdateNicknameChanged>(_onUpdateNicknameChanged);
    on<UpdateBioChanged>(_onUpdateBioChanged);
    on<UpdateAvatarRequested>(_onUpdateAvatarRequested);
    on<UpdateBackgroundRequested>(_onUpdateBackgroundRequested);
    on<SaveProfileRequested>(_onSaveProfileRequested);
  }

  void _onLoadUserProfile(
    LoadUserProfile event,
    Emitter<EditProfileState> emit,
  ) {
    emit(EditProfileLoaded(
      user: event.user,
      nickname: event.user.nickname,
      bio: event.user.bio ?? '',
      avatar: event.user.avatar,
      background: event.user.background,
    ));
  }

  void _onUpdateNicknameChanged(
    UpdateNicknameChanged event,
    Emitter<EditProfileState> emit,
  ) {
    if (state is EditProfileLoaded) {
      final currentState = state as EditProfileLoaded;
      emit(currentState.copyWith(nickname: event.nickname));
    }
  }

  void _onUpdateBioChanged(
    UpdateBioChanged event,
    Emitter<EditProfileState> emit,
  ) {
    if (state is EditProfileLoaded) {
      final currentState = state as EditProfileLoaded;
      emit(currentState.copyWith(bio: event.bio));
    }
  }

  Future<void> _onUpdateAvatarRequested(
    UpdateAvatarRequested event,
    Emitter<EditProfileState> emit,
  ) async {
    if (state is EditProfileLoaded) {
      emit(EditProfileUploading((state as EditProfileLoaded).user));

      final result = await uploadAvatarUseCase(
          UploadAvatarParams(filePath: event.filePath));

      result.fold(
        (failure) =>
            emit(EditProfileError(message: _mapFailureToMessage(failure))),
        (avatarUrl) {
          final currentState =
              state is EditProfileLoaded ? state as EditProfileLoaded : null;
          if (currentState != null) {
            emit(currentState.copyWith(avatar: avatarUrl));
          }
        },
      );
    }
  }

  Future<void> _onUpdateBackgroundRequested(
    UpdateBackgroundRequested event,
    Emitter<EditProfileState> emit,
  ) async {
    if (state is EditProfileLoaded) {
      emit(EditProfileUploading((state as EditProfileLoaded).user));

      final result = await uploadBackgroundUseCase(
          UploadBackgroundParams(filePath: event.filePath));

      result.fold(
        (failure) =>
            emit(EditProfileError(message: _mapFailureToMessage(failure))),
        (backgroundUrl) {
          final currentState =
              state is EditProfileLoaded ? state as EditProfileLoaded : null;
          if (currentState != null) {
            emit(currentState.copyWith(background: backgroundUrl));
          }
        },
      );
    }
  }

  Future<void> _onSaveProfileRequested(
    SaveProfileRequested event,
    Emitter<EditProfileState> emit,
  ) async {
    if (state is EditProfileLoaded) {
      final currentState = state as EditProfileLoaded;
      emit(EditProfileSaving(currentState.user));

      final result = await updateProfileUseCase(UpdateProfileParams(
        userId: currentState.user.id,
        nickname: currentState.nickname,
        avatar: currentState.avatar,
        background: currentState.background,
        bio: currentState.bio,
      ));

      result.fold(
        (failure) =>
            emit(EditProfileError(message: _mapFailureToMessage(failure))),
        (updatedUser) => emit(EditProfileSuccess(updatedUser)),
      );
    }
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure) {
      case ServerFailure():
        return failure.message;
      case NetworkFailure():
        return failure.message;
      case ValidationFailure():
        return failure.message;
      default:
        return failure.message.isNotEmpty ? failure.message : '未知错误';
    }
  }
}
