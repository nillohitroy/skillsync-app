import 'package:skillsync/user_role.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.profileImageUrl,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      role: UserRole.values.firstWhere(
        (e) => e.toString() == 'UserRole.${json['role']}',
      ),
      profileImageUrl: json['profileImageUrl'] as String?,
    );
  }

  final String id;

  final String email;

  final String fullName;

  final UserRole role;

  final String? profileImageUrl;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'fullName': fullName,
      'role': role.name,
      'profileImageUrl': profileImageUrl,
    };
  }
}
