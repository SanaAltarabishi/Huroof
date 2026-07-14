import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_texts.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/animated_fade_scale.dart';
import '../../../../core/widgets/app_background.dart';
import '../widgets/register_widgeet/register_card.dart';
import '../widgets/validation_utils.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/animated_logo.dart';

// step 1 : Sign Up: POST /api/register/
// Payload: email, password

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<AuthCubit>(),
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  //_________________________________________________________________-
  String? _validateEmail(String? value) {
    return value.validateEmail(AppTexts.emailRequired);
  }

  String? _validatePassword(String? value) {
    return value.validatePassword(
      AppTexts.passwordRequired,
      AppTexts.passwordHint,
    );
  }

  String? _validateConfirmPassword(String? value) {
    return value.validateConfirmPassword(
      _passwordController.text,
      AppTexts.confirmPasswordRequired,
      AppTexts.passwordRequired,
    );
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().registerParent(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  //_________________________________________________________________-
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state.status == AuthStatus.success) {
                context.go(AppRoutes.addChild, extra: state.parent!.id);
              } else if (state.status == AuthStatus.failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.errorMessage ?? 'حدث خطأ')),
                );
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 36,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const AnimatedFadeScale(child: AnimatedLogo()),
                      const SizedBox(height: 24),
                      AnimatedFadeScale(
                        delay: const Duration(milliseconds: 120),
                        child: RegisterCard(
                          emailController: _emailController,
                          passwordController: _passwordController,
                          confirmController: _confirmController,
                          isPasswordVisible: _isPasswordVisible,
                          isConfirmPasswordVisible: _isConfirmPasswordVisible,
                          onPasswordVisibilityChanged: () {
                            setState(
                              () => _isPasswordVisible = !_isPasswordVisible,
                            );
                          },
                          onConfirmPasswordVisibilityChanged: () {
                            setState(
                              () => _isConfirmPasswordVisible =
                                  !_isConfirmPasswordVisible,
                            );
                          },
                          validateEmail: _validateEmail,
                          validatePassword: _validatePassword,
                          validateConfirmPassword: _validateConfirmPassword,
                          onSubmit: () => _submit(context),
                          isLoading: state.isLoading,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
