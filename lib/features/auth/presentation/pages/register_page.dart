import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/mock/mock_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_button.dart';
import '../blocs/auth_bloc.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _phoneController = TextEditingController();
  final _smsCodeController = TextEditingController();
  final _nicknameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _canSendSms = true;
  int _countdown = 60;

  @override
  void dispose() {
    _phoneController.dispose();
    _smsCodeController.dispose();
    _nicknameController.dispose();
    super.dispose();
  }

  void _startCountdown() {
    setState(() {
      _canSendSms = false;
      _countdown = 60;
    });

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;

      setState(() {
        _countdown--;
      });

      if (_countdown <= 0) {
        setState(() {
          _canSendSms = true;
        });
        return false;
      }
      return true;
    });
  }

  void _sendSmsCode() {
    final phone = _phoneController.text.trim();
    if (phone.length != 11) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请输入正确的手机号')),
      );
      return;
    }

    context.read<AuthBloc>().add(SendSmsCodeRequested(
          phone: phone,
          type: 'register',
        ));
  }

  void _register() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    context.read<AuthBloc>().add(RegisterRequested(
          phone: _phoneController.text.trim(),
          smsCode: _smsCodeController.text.trim(),
          nickname: _nicknameController.text.trim(),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is SmsCodeSent) {
              _startCountdown();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('验证码已发送')),
              );
            }
            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.spacingL),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 60),
                    Icon(
                      PhosphorIcons.tShirt(),
                      size: 80,
                      color: AppColors.accent,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      '注册账号',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeXXL,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '加入今日穿搭，分享你的穿搭',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeM,
                        color: AppColors.grey600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 48),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(11),
                      ],
                      decoration: InputDecoration(
                        labelText: '手机号',
                        hintText: '请输入手机号',
                        prefixIcon: Icon(PhosphorIcons.phone()),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '请输入手机号';
                        }
                        if (value.length != 11) {
                          return '请输入正确的手机号';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.spacingM),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _smsCodeController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(6),
                            ],
                            decoration: InputDecoration(
                              labelText: '验证码',
                              hintText: '请输入验证码',
                              prefixIcon: Icon(PhosphorIcons.shieldCheck()),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 16,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return '请输入验证码';
                              }
                              if (value.length != 6) {
                                return '请输入6位验证码';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: _canSendSms ? _sendSmsCode : null,
                            borderRadius: BorderRadius.circular(8),
                            splashColor: _canSendSms
                                ? AppColors.accent.withOpacity(0.1)
                                : Colors.transparent,
                            child: Container(
                              height: 56,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: _canSendSms
                                      ? AppColors.accent
                                      : AppColors.grey300,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: state is SmsCodeSending
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: AppColors.accent,
                                        ),
                                      )
                                    : Text(
                                        _canSendSms
                                            ? '获取验证码'
                                            : '${_countdown}s',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: _canSendSms
                                              ? AppColors.accent
                                              : AppColors.grey400,
                                          fontWeight: _canSendSms
                                              ? FontWeight.w500
                                              : FontWeight.normal,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.spacingM),
                    TextFormField(
                      controller: _nicknameController,
                      decoration: InputDecoration(
                        labelText: '昵称',
                        hintText: '请输入昵称',
                        prefixIcon: Icon(PhosphorIcons.user()),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '请输入昵称';
                        }
                        if (value.length < 2) {
                          return '昵称至少2个字符';
                        }
                        if (value.length > 20) {
                          return '昵称最多20个字符';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.spacingL),
                    AppButton(
                      text: '注册',
                      onPressed: _register,
                      type: AppButtonType.primary,
                      isLoading: state is AuthLoading,
                      isFullWidth: true,
                    ),
                    const SizedBox(height: AppConstants.spacingM),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('已有账号？去登录'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.grey600,
                      ),
                    ),
                    if (MockConfig.enabled) ...[
                      const SizedBox(height: AppConstants.spacingM),
                      TextButton.icon(
                        onPressed: () {
                          _phoneController.text = MockConfig.testPhone;
                          _smsCodeController.text = MockConfig.testSmsCode;
                          _nicknameController.text = '测试用户';
                        },
                        icon: Icon(
                          PhosphorIcons.magicWand(),
                          size: 16,
                        ),
                        label: const Text('使用测试账号'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.grey600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
