class AuthService {
  // Hardcoded login
  static bool login(String username, String password) {
    if (username == "Saurabh" && password == "123") {
      return true;
    }
    return false;
  }
}
