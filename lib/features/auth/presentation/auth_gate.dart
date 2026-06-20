import 'package:delivery_platform/core/providers/session_provider.dart';
import 'package:delivery_platform/features/auth/presentation/splash_screen.dart';
import 'package:delivery_platform/features/home/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'login_screen.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionAsync = ref.watch(sessionProvider);

    return sessionAsync.when(
      loading: () => const SplashScreen(),
      error: (error, stackTrace) => _AuthErrorScreen(
        message: 'No pudimos verificar la sesión.',
        detail: error.toString(),
      ),
      data: (session) {
        if (session == null) {
          return const LoginScreen();
        }

        return HomeScreen(
          profile: session,
          sessionEmail: session.email ?? '',
        );
      },
    );
  }
}

class _AuthErrorScreen extends StatelessWidget {
  const _AuthErrorScreen({
    required this.message,
    required this.detail,
  });

  final String message;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline_rounded, size: 64),
                const SizedBox(height: 16),
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Text(detail, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
