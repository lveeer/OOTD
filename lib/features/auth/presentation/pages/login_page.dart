import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/mock/mock_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_button.dart';
import '../blocs/auth_bloc.dart';
import 'register_page.dart';
import '../../../../main.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _phoneController = TextEditingController();
  final _smsCodeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _canSendSms = true;
  int _countdown = 60;
  String? _phoneError;

  @override
  void dispose() {
    _phoneController.dispose();
    _smsCodeController.dispose();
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
      setState(() {
        _phoneError = '请输入正确的手机号';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请输入正确的手机号')),
      );
      return;
    }

    setState(() {
      _phoneError = null;
    });

    context.read<AuthBloc>().add(SendSmsCodeRequested(
          phone: phone,
          type: 'login',
        ));
  }

  void _login() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    context.read<AuthBloc>().add(LoginRequested(
          phone: _phoneController.text.trim(),
          smsCode: _smsCodeController.text.trim(),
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
            if (state is AuthAuthenticated) {
              // 登录成功，清空导航栈并返回主页面
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const MainScreen()),
                (route) => false,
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
                      color: AppColors.accent, // 黑色
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      '今日穿搭',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeXXL,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '分享穿搭，发现好物',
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
                    const SizedBox(height: AppConstants.spacingL),
                    AppButton(
                      text: '登录',
                      onPressed: _login,
                      type: AppButtonType.primary,
                      isLoading: state is AuthLoading,
                      isFullWidth: true,
                    ),
                    const SizedBox(height: AppConstants.spacingM),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const RegisterPage(),
                          ),
                        );
                      },
                      child: const Text('还没有账号？去注册'),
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
                          setState(() {
                            _phoneError = null;
                          });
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
