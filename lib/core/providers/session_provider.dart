import 'package:delivery_platform/core/models/app_user.dart';
import 'package:delivery_platform/core/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final sessionProvider = StreamProvider<AppUser?>((ref) {
  return ref.watch(authRepositoryProvider).sessionChanges;
});
