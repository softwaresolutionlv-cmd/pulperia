import 'dart:async';

import 'package:delivery_platform/core/models/app_user.dart';

class AuthRepository {
  AuthRepository();

  static final StreamController<AppUser?> _sessionController =
      StreamController<AppUser?>.broadcast();
  static final Map<String, _DemoAccount> _accounts = <String, _DemoAccount>{};
  static AppUser? _currentUser;

  static final _DemoAccount _seedAccount = _DemoAccount(
    user: AppUser(
      id: 'demo-user',
      fullName: 'Usuario Demo',
      phone: '000-0000',
      role: UserRole.client,
      createdAt: DateTime(2026, 6, 19),
      isActive: true,
      email: 'demo@pulperia.app',
    ),
    password: 'demo1234',
  );

  Stream<AppUser?> get sessionChanges async* {
    yield _currentUser;
    yield* _sessionController.stream;
  }

  AppUser? get currentUser => _currentUser;

  Future<void> signInWithPassword({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));

    final normalized = email.trim().toLowerCase();
    final account = _accounts[normalized] ?? _seedAccountIfMatch(normalized);

    if (account == null || account.password != password) {
      throw Exception('Correo o contraseña incorrectos.');
    }

    _setSession(account.user.copyWith(email: normalized));
  }

  Future<void> signUpWithPassword({
    required String email,
    required String password,
    required String fullName,
    required String phone,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));

    final normalized = email.trim().toLowerCase();
    if (_accounts.containsKey(normalized) ||
        normalized == _seedAccount.user.email) {
      throw Exception('Ya existe una cuenta con ese correo.');
    }

    final user = AppUser(
      id: normalized,
      fullName: fullName.trim().isEmpty ? 'Sin nombre' : fullName.trim(),
      phone: phone.trim(),
      role: UserRole.client,
      createdAt: DateTime.now(),
      isActive: true,
      email: normalized,
    );

    _accounts[normalized] = _DemoAccount(user: user, password: password);
    _setSession(user);
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final normalized = email.trim().toLowerCase();
    if (!_accounts.containsKey(normalized) &&
        normalized != _seedAccount.user.email) {
      throw Exception('No encontramos una cuenta con ese correo.');
    }
  }

  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _currentUser = null;
    if (!_sessionController.isClosed) {
      _sessionController.add(null);
    }
  }

  Future<AppUser> updateCurrentProfile({
    required String fullName,
    required String phone,
    String? email,
  }) async {
    final current = _currentUser;
    if (current == null) {
      throw Exception('No hay una sesion activa.');
    }

    final updated = current.copyWith(
      fullName: fullName.trim().isEmpty ? current.fullName : fullName.trim(),
      phone: phone.trim(),
      email: email ?? current.email,
    );
    _setSession(updated);
    return updated;
  }

  Future<AppUser?> fetchCurrentProfile() async {
    return currentUser;
  }

  Future<AppUser> upsertProfile({
    required String userId,
    required String fullName,
    required String phone,
    UserRole role = UserRole.client,
  }) async {
    final user = AppUser(
      id: userId,
      fullName: fullName,
      phone: phone,
      role: role,
      createdAt: DateTime.now(),
      isActive: true,
      email: userId.contains('@') ? userId : null,
    );
    _currentUser = user;
    return user;
  }

  Future<AppUser> ensureProfile({
    required String userId,
    required String email,
    String fullName = '',
    String phone = '',
  }) async {
    final existing = currentUser;
    if (existing != null) {
      return existing.copyWith(email: email);
    }

    final user = AppUser(
      id: userId,
      fullName: fullName.isEmpty ? 'Sin nombre' : fullName,
      phone: phone,
      role: UserRole.client,
      createdAt: DateTime.now(),
      isActive: true,
      email: email,
    );
    _currentUser = user;
    return user;
  }

  void _setSession(AppUser user) {
    _currentUser = user;
    if (!_sessionController.isClosed) {
      _sessionController.add(user);
    }
  }

  _DemoAccount? _seedAccountIfMatch(String email) {
    return email == _seedAccount.user.email ? _seedAccount : null;
  }
}

class _DemoAccount {
  const _DemoAccount({required this.user, required this.password});

  final AppUser user;
  final String password;
}
