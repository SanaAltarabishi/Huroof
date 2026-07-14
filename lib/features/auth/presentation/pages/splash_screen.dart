import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_app/core/routes/app_routes.dart';
import '../../../../core/widgets/app_background.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: InkWell(
          onTap: () => context.go(AppRoutes.login),
          child: Container(),
        ),
      ),
    );
  }
}
