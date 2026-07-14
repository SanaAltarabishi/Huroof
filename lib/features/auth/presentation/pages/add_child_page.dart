import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_texts.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/animated_fade_scale.dart';
import '../../../../core/widgets/app_background.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/animated_logo.dart';
import '../widgets/add_child_widget/add_child_card.dart';

// POST /api/child/create/
/// Payload: name, age, avatar_code (مثال: Avatar_5) -> Response: status, child_id
class AddChildPage extends StatelessWidget {
  final String parentId;

  const AddChildPage({super.key, required this.parentId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthCubit>(),
      child: const _AddChildView(),
    );
  }
}

class _AddChildView extends StatefulWidget {
  const _AddChildView();

  @override
  State<_AddChildView> createState() => _AddChildViewState();
}

class _AddChildViewState extends State<_AddChildView> {
  final _nameController = TextEditingController();
  double _age = 6;
  String? _selectedAvatar;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    if (_nameController.text.trim().isEmpty || _selectedAvatar == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppTexts.addChildValidationMessage)),
      );
      return;
    }
    context.read<AuthCubit>().createChild(
      name: _nameController.text.trim(),
      age: _age.round(),
      avatarCode: _selectedAvatar!,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state.status == AuthStatus.success &&
                  state.lastCreatedChild != null) {
                context.go(
                  AppRoutes.remedialBoard,
                  //  extra: state.lastCreatedChild!.id,
                  extra: (
                    childId: state.lastCreatedChild!.id,
                    avatarCode: state.lastCreatedChild!.avatarCode,
                  ),
                );
              } else if (state.status == AuthStatus.failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.errorMessage ?? AppTexts.genericErrorMessage,
                    ),
                  ),
                );
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 36,
                ),
                child: Column(
                  children: [
                    const AnimatedFadeScale(child: AnimatedLogo()),
                    const SizedBox(height: 24),
                    AnimatedFadeScale(
                      delay: const Duration(milliseconds: 120),
                      child: AddChildCard(
                        nameController: _nameController,
                        age: _age,
                        selectedAvatar: _selectedAvatar,
                        isLoading: state.isLoading,
                        onAgeChanged: (value) => setState(() => _age = value),
                        onAvatarSelected: (code) =>
                            setState(() => _selectedAvatar = code),
                        onSubmit: () => _submit(context),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
