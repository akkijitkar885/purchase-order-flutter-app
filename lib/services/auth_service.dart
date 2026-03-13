import '../models/user_model.dart';

enum UserRole { admin, level1, level2 }

class AuthService {
  static UserModel? currentUser;

  // Hardcoded login (already exists in your project)
  static bool login(String username, String password) {
    if (username == "Saurabh" && password == "123") {
      currentUser = UserModel(username: "Saurabh", role: UserRole.admin);
      return true;
    }
    if (username == "Shubham" && password == "123") {
      currentUser = UserModel(username: "Shubham", role: UserRole.level1);
      return true;
    }
    if (username == "Amol" && password == "123") {
      currentUser = UserModel(username: "Amol", role: UserRole.level2);
      return true;
    }
    return false;
  }

  // ✅ ADD THIS METHOD (THIS FIXES YOUR ERROR)
  // static void setLoggedInUser(Map<String, dynamic> userJson) {
  //   final roleString = userJson['UserRole'] ?? "";
  //
  //   UserRole role = UserRole.level1;
  //
  //   if (roleString.toLowerCase() == "admin") {
  //     role = UserRole.admin;
  //   } else if (roleString.toLowerCase().contains("level1")) {
  //     role = UserRole.level1;
  //   } else if (roleString.toLowerCase().contains("level2")) {
  //     role = UserRole.level2;
  //   }
  //
  //   currentUser = UserModel(
  //     username: userJson['Username'],
  //     role: role,
  //   );
  // }

  static void setLoggedInUser(Map<String, dynamic> userJson) {
    final roleString = (userJson['UserRole'] ?? "").toString().toLowerCase();

    UserRole role = UserRole.level1;

    if (roleString == "admin") {
      role = UserRole.admin;
    }
    else if (roleString == "l1" || roleString.contains("level1")) {
      role = UserRole.level1;
    }
    else if (roleString == "l2" || roleString.contains("level2")) {
      role = UserRole.level2;
    }

    currentUser = UserModel(
      username: userJson['Username'],
      role: role,
    );

    print("✅ Logged user: ${userJson['Username']} role: $role");
  }

  static bool isAdmin() => currentUser?.role == UserRole.admin;
  static bool isLevel1() => currentUser?.role == UserRole.level1;
  static bool isLevel2() => currentUser?.role == UserRole.level2;

  static void logout() {
    currentUser = null;
  }
}

