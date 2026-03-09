import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/dashboard_page.dart';
import 'admin_dashboard.dart';
import 'face_login_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  String errorMessage = "";

  late AnimationController _controller;
  late Animation<Color?> _color1;
  late Animation<Color?> _color2;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _color1 = ColorTween(
      begin: Colors.blue.shade400,
      end: Colors.purple.shade400,
    ).animate(_controller);

    _color2 = ColorTween(
      begin: Colors.orange.shade300,
      end: Colors.pink.shade300,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // ✅ Animated Gradient Background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      _color1.value!,
                      _color2.value!,
                    ],
                  ),
                ),
              );
            },
          ),

          // ✅ Login Card
          Center(
            child: Container(
              width: 350,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Login",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  buildField(usernameController, "Username", Icons.person),
                  const SizedBox(height: 10),
                  buildField(passwordController, "Password", Icons.lock, isPassword: true),

                  const SizedBox(height: 10),

                  if (errorMessage.isNotEmpty)
                    Text(errorMessage, style: const TextStyle(color: Colors.red)),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: handleLogin,
                    child: const Text("Login"),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const FaceLoginPage()),
                      );
                    },
                    icon: const Icon(Icons.face),
                    label: const Text("Login with Face"),
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  void handleLogin() {
    final success = AuthService.login(
      usernameController.text.trim(),
      passwordController.text.trim(),
    );

    if (!success) {
      setState(() => errorMessage = "Invalid login");
      return;
    }

    if (AuthService.isAdmin()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminDashboard()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardPage()),
      );
    }
  }


  Widget buildField(TextEditingController controller, String hint, IconData icon,
      {bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
