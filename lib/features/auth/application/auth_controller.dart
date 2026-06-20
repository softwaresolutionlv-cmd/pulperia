import 'dart:async';

import 'package:delivery_platform/core/providers/auth_provider.dart';
import 'package:delivery_platform/features/auth/data/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthController extends AsyncNotifier<void> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  FutureOr<void> build() {
    return null;
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading<void>();
    try {
      await _repository.signInWithPassword(email: email, password: password);
      state = const AsyncData<void>(null);
      return true;
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      return false;
    }
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  }) async {
    state = const AsyncLoading<void>();
    try {
      await _repository.signUpWithPassword(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
      );
      state = const AsyncData<void>(null);
      return true;
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      return false;
    }
  }

  Future<bool> resetPassword(String email) async {
    state = const AsyncLoading<void>();
    try {
      await _repository.sendPasswordResetEmail(email);
      state = const AsyncData<void>(null);
      return true;
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      return false;
    }
  }

  Future<void> signOut() async {
    state = const AsyncLoading<void>();
    try {
      await _repository.signOut();
      state = const AsyncData<void>(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<bool> updateProfile({
    required String fullName,
    required String phone,
    String? email,
  }) async {
    state = const AsyncLoading<void>();
    try {
      await _repository.updateCurrentProfile(
        fullName: fullName,
        phone: phone,
        email: email,
      );
      state = const AsyncData<void>(null);
      return true;
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      return false;
    }
  }
}
