// enum UserRole { admin, level1, level2 }
//
// class AppUser {
//   final String username;
//   final String password;
//   final UserRole role;
//
//   AppUser({
//     required this.username,
//     required this.password,
//     required this.role,
//   });
// }

import '../services/auth_service.dart';
// class AppUser {
//   final String username;
//   final String role;
//   final String client;
//   final String? imageBase64;
//
//   AppUser({
//     required this.username,
//     required this.role,
//     required this.client,
//     this.imageBase64,
//   });
//
//   factory AppUser.fromJson(Map<String, dynamic> json) {
//     return AppUser(
//       username: json['Username'],
//       role: json['UserRole'],
//       client: json['Client'],
//       imageBase64: json['ProfileImage'],
//     );
//   }
// }

class UserModel {
  final String username;
  final UserRole role;

  UserModel({
    required this.username,
    required this.role,
  });
}