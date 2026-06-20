import 'package:delivery_platform/core/models/app_user.dart';
import 'package:delivery_platform/features/navigation/presentation/app_shell.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.profile,
    required this.sessionEmail,
  });

  final AppUser? profile;
  final String sessionEmail;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      profile: profile,
      sessionEmail: sessionEmail,
    );
  }
}
