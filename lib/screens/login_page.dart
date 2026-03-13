// import 'package:flutter/material.dart';
// import '../services/auth_service.dart';
// import '../services/dashboard_page.dart';
// import 'admin_dashboard.dart';
// import 'face_login_page.dart';
//
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});
//
//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage>
//     with SingleTickerProviderStateMixin {
//
//   final usernameController = TextEditingController();
//   final passwordController = TextEditingController();
//
//   String errorMessage = "";
//
//   late AnimationController _controller;
//   late Animation<Color?> _color1;
//   late Animation<Color?> _color2;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 4),
//     )..repeat(reverse: true);
//
//     _color1 = ColorTween(
//       begin: Colors.blue.shade400,
//       end: Colors.purple.shade400,
//     ).animate(_controller);
//
//     _color2 = ColorTween(
//       begin: Colors.orange.shade300,
//       end: Colors.pink.shade300,
//     ).animate(_controller);
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     usernameController.dispose();
//     passwordController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//
//           // ✅ Animated Gradient Background
//           AnimatedBuilder(
//             animation: _controller,
//             builder: (context, _) {
//               return Container(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: [
//                       _color1.value!,
//                       _color2.value!,
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//
//           // ✅ Login Card
//           Center(
//             child: Container(
//               width: 350,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.95),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Text(
//                     "Login",
//                     style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 20),
//
//                   buildField(usernameController, "Username", Icons.person),
//                   const SizedBox(height: 10),
//                   buildField(passwordController, "Password", Icons.lock, isPassword: true),
//
//                   const SizedBox(height: 10),
//
//                   if (errorMessage.isNotEmpty)
//                     Text(errorMessage, style: const TextStyle(color: Colors.red)),
//
//                   const SizedBox(height: 10),
//
//                   ElevatedButton(
//                     onPressed: handleLogin,
//                     child: const Text("Login"),
//                   ),
//                   ElevatedButton.icon(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (_) => const FaceLoginPage()),
//                       );
//                     },
//                     icon: const Icon(Icons.face),
//                     label: const Text("Login with Face"),
//                   ),
//
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//
//   void handleLogin() {
//     final success = AuthService.login(
//       usernameController.text.trim(),
//       passwordController.text.trim(),
//     );
//
//     if (!success) {
//       setState(() => errorMessage = "Invalid login");
//       return;
//     }
//
//     if (AuthService.isAdmin()) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const AdminDashboard()),
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const DashboardPage()),
//       );
//     }
//   }
//
//
//   Widget buildField(TextEditingController controller, String hint, IconData icon,
//       {bool isPassword = false}) {
//     return TextField(
//       controller: controller,
//       obscureText: isPassword,
//       decoration: InputDecoration(
//         hintText: hint,
//         prefixIcon: Icon(icon),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/dashboard_page.dart';
import '../services/face_engine_service.dart';
import '../services/user_api_service.dart';
import '../widgets/face_capture_dialog.dart';
import 'admin_dashboard.dart';
import 'face_login_page.dart';
import 'package:google_fonts/google_fonts.dart';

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

    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   await FaceEngineService.init();
    //
    //   final users = await UserApiService().getUsers();
    //
    //   await FaceEngineService.registerAllUsers(users);
    // });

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

          Container(
            color: Colors.white,
          ),          // ✅ Animated Gradient Background
          /*AnimatedBuilder(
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
          ),*/

          // ✅ Login Card
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.88,
              // width: 320,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                //  color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(24),

                border: Border.all(
                  color: Colors.white,
                  width: 1.5,
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                  BoxShadow(
                    color: Colors.white.withOpacity(0.8),
                    blurRadius: 10,
                    offset: const Offset(-5, -5),
                  ),
                ],
              ),

              /* decoration: BoxDecoration(
                color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(20),
              ),*/
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Welcome Back",
                    style: GoogleFonts.pacifico(
                      fontSize: 28,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),

                  Text(
                    "Sign in to continue",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 20),                 /* const Text(
                    "Welcome Back",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),*/
                  /*const Text(
                    "Login",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),*/
                  const SizedBox(height: 20),

                  buildField(usernameController, "Username", Icons.person),
                  const SizedBox(height: 10),
                  buildField(passwordController, "Password", Icons.lock, isPassword: true),

                  const SizedBox(height: 10),

                  if (errorMessage.isNotEmpty)
                    Text(errorMessage, style: const TextStyle(color: Colors.red)),

                  /*const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: handleLogin,
                    child: const Text("Login"),
                  ),*/
                  //my code
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1877F2), // Facebook/Instagram blue
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Expanded(
                        child: Divider(
                          thickness: 1,
                          color: Colors.grey,
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "OR",
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),

                      const Expanded(
                        child: Divider(
                          thickness: 1,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const FaceLoginPage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1877F2), // same blue as login
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(
                        Icons.face,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Login with Face",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  /*   ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const FaceLoginPage()),
                      );
                    },
                    icon: const Icon(Icons.face),
                    label: const Text("Login with Face"),
                  ),*/

                  // NEW BUTTON (Upload Image - Test Only)
                  // ElevatedButton.icon(
                  //   onPressed: pickImageAndMatch,
                  //   icon: const Icon(Icons.face),
                  //   label: const Text("Login with face s3"),
                  // ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  // Future<void> pickImageAndMatch() async {
  //
  //   showDialog(
  //     context: context,
  //     barrierColor: Colors.black54,
  //     builder: (_) {
  //
  //       return FaceCaptureDialog(
  //
  //         onCapture: (imagePath) async {
  //
  //           final matchedUsername =
  //           await FaceEngineService.verifyFace(imagePath);
  //
  //           if (matchedUsername == null) {
  //             print("Face not recognized");
  //             return;
  //           }
  //
  //           final users = await UserApiService().getUsers();
  //
  //           Map<String, dynamic>? user;
  //
  //           for (var u in users) {
  //             if (u["Username"].toString().toLowerCase() ==
  //                 matchedUsername.toLowerCase()) {
  //               user = u;
  //               break;
  //             }
  //           }
  //
  //           if (user == null) return;
  //
  //           AuthService.setLoggedInUser(user);
  //
  //           if (AuthService.isAdmin()) {
  //
  //             Navigator.pushReplacement(
  //               context,
  //               MaterialPageRoute(
  //                 builder: (_) => const AdminDashboard(),
  //               ),
  //             );
  //
  //           } else {
  //
  //             Navigator.pushReplacement(
  //               context,
  //               MaterialPageRoute(
  //                 builder: (_) => const DashboardPage(),
  //               ),
  //             );
  //
  //           }
  //
  //         },
  //       );
  //
  //     },
  //   );
  // }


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
