enum UserRole { client, merchant, driver, admin }

extension UserRoleX on UserRole {
  String get value => name;

  String get label {
    switch (this) {
      case UserRole.client:
        return 'Cliente';
      case UserRole.merchant:
        return 'Comercio';
      case UserRole.driver:
        return 'Repartidor';
      case UserRole.admin:
        return 'Administrador';
    }
  }

  static UserRole fromValue(String value) {
    return UserRole.values.firstWhere(
      (role) => role.name == value,
      orElse: () => UserRole.client,
    );
  }
}

class AppUser {
  const AppUser({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.role,
    required this.createdAt,
    required this.isActive,
    this.email,
  });

  final String id;
  final String fullName;
  final String? phone;
  final UserRole role;
  final DateTime createdAt;
  final bool isActive;
  final String? email;

  AppUser copyWith({
    String? id,
    String? fullName,
    String? phone,
    UserRole? role,
    DateTime? createdAt,
    bool? isActive,
    String? email,
  }) {
    return AppUser(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
      email: email ?? this.email,
    );
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      id: map['id'] as String,
      fullName: (map['full_name'] as String?)?.trim().isNotEmpty == true
          ? map['full_name'] as String
          : 'Sin nombre',
      phone: map['phone'] as String?,
      role: UserRoleX.fromValue((map['role'] as String?) ?? 'client'),
      createdAt: DateTime.parse(map['created_at'] as String),
      isActive: (map['is_active'] as bool?) ?? true,
      email: map['email'] as String?,
    );
  }
}
