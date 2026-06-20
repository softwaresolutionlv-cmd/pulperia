import 'package:delivery_platform/app/app_theme.dart';
import 'package:delivery_platform/features/auth/presentation/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeliveryPlatformApp extends ConsumerWidget {
  const DeliveryPlatformApp({
    super.key,
    this.overrideHome,
  });

  final Widget? overrideHome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pulperia',
      theme: buildAppTheme(),
      home: overrideHome ?? const AuthGate(),
    );
  }
}
