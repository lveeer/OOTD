import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/services/image_picker_service.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import '../../domain/usecases/upload_avatar_usecase.dart';
import '../../domain/usecases/upload_background_usecase.dart';
import '../blocs/edit_profile_bloc.dart';

final getIt = GetIt.instance;

/// 编辑资料页面
class EditProfilePage extends StatefulWidget {
  final UserEntity user;

  const EditProfilePage({
    super.key,
    required this.user,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _nicknameController;
  late TextEditingController _bioController;
  late EditProfileBloc _editProfileBloc;
  final ImagePickerService _imagePickerService = ImagePickerService();

  @override
  void initState() {
    super.initState();
    _nicknameController = TextEditingController(text: widget.user.nickname);
    _bioController = TextEditingController(text: widget.user.bio ?? '');

    // 创建 Bloc
    _editProfileBloc = EditProfileBloc(
      updateProfileUseCase: getIt<UpdateProfileUseCase>(),
      uploadAvatarUseCase: getIt<UploadAvatarUseCase>(),
      uploadBackgroundUseCase: getIt<UploadBackgroundUseCase>(),
    );

    // 加载用户资料
    _editProfileBloc.add(LoadUserProfile(user: widget.user));
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _bioController.dispose();
    _editProfileBloc.close();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    try {
      final mediaFile = await _imagePickerService.pickImage(
        maxWidth: 800,
        maxHeight: 800,
        quality: 90,
      );

      if (mediaFile != null && mounted) {
        _editProfileBloc.add(
          UpdateAvatarRequested(filePath: mediaFile.path),
        );
      }
    } catch (e) {
      _showErrorSnackBar('选择头像失败');
    }
  }

  Future<void> _pickBackground() async {
    try {
      final mediaFile = await _imagePickerService.pickImage(
        maxWidth: 1920,
        maxHeight: 1080,
        quality: 85,
      );

      if (mediaFile != null && mounted) {
        _editProfileBloc.add(
          UpdateBackgroundRequested(filePath: mediaFile.path),
        );
      }
    } catch (e) {
      _showErrorSnackBar('选择背景图失败');
    }
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _editProfileBloc,
      child: BlocListener<EditProfileBloc, EditProfileState>(
        listener: (context, state) {
          if (state is EditProfileError) {
            _showErrorSnackBar(state.message);
          } else if (state is EditProfileSuccess) {
            _showSuccessSnackBar('资料更新成功');
            // 返回更新后的用户数据
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) {
                Navigator.pop(context, state.user);
              }
            });
          }
        },
        child: BlocBuilder<EditProfileBloc, EditProfileState>(
          builder: (context, state) {
            return Scaffold(
              appBar: _buildAppBar(state),
              body: _buildBody(state),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(EditProfileState state) {
    final isSaving = state is EditProfileSaving;

    return AppBar(
      title: const Text('编辑资料'),
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: Icon(PhosphorIcons.arrowLeft()),
        onPressed: isSaving ? null : () => Navigator.pop(context),
      ),
      actions: [
        TextButton(
          onPressed: isSaving ? null : _handleSave,
          child: isSaving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('保存'),
        ),
      ],
    );
  }

  Widget _buildBody(EditProfileState state) {
    if (state is EditProfileInitial) {
      return const Center(child: CircularProgressIndicator());
    }

    final avatarUrl =
        state is EditProfileLoaded ? state.avatar : widget.user.avatar;
    final backgroundUrl =
        state is EditProfileLoaded ? state.background : widget.user.background;
    final isLoading = state is EditProfileUploading;

    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              // 背景图区域（使用 Stack 来放置 Positioned）
              SizedBox(
                height: 200,
                width: double.infinity,
                child: Stack(
                  children: [
                    // 背景图
                    GestureDetector(
                      onTap: _pickBackground,
                      child: Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.accent.withOpacity(0.3),
                              AppColors.accent.withOpacity(0.1),
                            ],
                          ),
                        ),
                        child: (backgroundUrl?.isNotEmpty ?? false)
                            ? CachedNetworkImage(
                                imageUrl: backgroundUrl!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: 200,
                              )
                            : null,
                      ),
                    ),
                    // 更换背景图按钮
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: _pickBackground,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            borderRadius:
                                BorderRadius.circular(AppConstants.radiusM),
                          ),
                          child: Icon(
                            PhosphorIcons.camera(),
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // 用户信息
              Transform.translate(
                offset: const Offset(0, -50),
                child: Column(
                  children: [
                    // 头像
                    GestureDetector(
                      onTap: _pickAvatar,
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 4,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 50,
                              backgroundImage:
                                  avatarUrl != null && avatarUrl.isNotEmpty
                                      ? CachedNetworkImageProvider(avatarUrl)
                                      : null,
                              backgroundColor: AppColors.grey100,
                              child: (avatarUrl == null || avatarUrl.isEmpty)
                                  ? Icon(
                                      PhosphorIcons.user(),
                                      size: 40,
                                      color: AppColors.grey400,
                                    )
                                  : null,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: AppColors.accent,
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 2),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      width: 14,
                                      height: 14,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Colors.white),
                                      ),
                                    )
                                  : Icon(
                                      PhosphorIcons.camera(),
                                      color: Colors.white,
                                      size: 14,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingL),
                    // 表单
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.spacingL,
                      ),
                      child: Column(
                        children: [
                          // 昵称输入
                          _buildTextField(
                            label: '昵称',
                            controller: _nicknameController,
                            onChanged: (value) {
                              _editProfileBloc.add(
                                UpdateNicknameChanged(nickname: value),
                              );
                            },
                            maxLength: 20,
                          ),
                          const SizedBox(height: AppConstants.spacingL),
                          // 个人简介输入
                          _buildTextField(
                            label: '个人简介',
                            controller: _bioController,
                            onChanged: (value) {
                              _editProfileBloc.add(
                                UpdateBioChanged(bio: value),
                              );
                            },
                            maxLines: 4,
                            maxLength: 150,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppConstants.spacingXL * 2),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (isLoading)
          Container(
            color: Colors.black.withOpacity(0.3),
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
    int maxLines = 1,
    int? maxLength,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: AppConstants.fontSizeM,
            fontWeight: FontWeight.w600,
            color: AppColors.grey700,
          ),
        ),
        const SizedBox(height: AppConstants.spacingS),
        TextField(
          controller: controller,
          onChanged: onChanged,
          maxLines: maxLines,
          maxLength: maxLength,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.grey50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusM),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacingM,
              vertical: AppConstants.spacingM,
            ),
            counterText: '',
          ),
        ),
      ],
    );
  }

  void _handleSave() {
    _editProfileBloc.add(const SaveProfileRequested());
  }
}
