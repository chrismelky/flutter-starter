class UserEntity {
  final String id;
  final String name;
  final String phone;
  final String role;
  final bool biometricEnabled;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    required this.biometricEnabled,
    required this.createdAt,
  });
}
