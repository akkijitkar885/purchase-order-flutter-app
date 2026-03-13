import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../services/user_api_service.dart';
import '../services/face_engine_service.dart';
import '../services/auth_service.dart';
import 'admin_dashboard.dart';
import '../services/dashboard_page.dart';

class FaceLoginPage extends StatefulWidget {
  const FaceLoginPage({super.key});

  @override
  State<FaceLoginPage> createState() => _FaceLoginPageState();
}

class _FaceLoginPageState extends State<FaceLoginPage> {
  late CameraController _controller;
  bool ready = false;
  bool processing = false;

  // @override
  // void initState() {
  //   super.initState();
  //   initCamera();
  //   FaceEngineService.init();
  // }
  // @override
  // void initState() {
  //   super.initState();
  //   initCamera();
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     FaceEngineService.init();
  //   });
  // }
  // @override
  // void initState() {
  //   super.initState();
  //   initCamera();
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //     await FaceEngineService.init();
  //     await prepareFaces(); // 🔥 THIS IS MANDATORY
  //   });
  // }

  @override
  void initState() {
    super.initState();
    initCamera();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await FaceEngineService.init();

      final users = await UserApiService().getUsers();
      await FaceEngineService.registerAllUsers(users);
    });
  }



  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  Future<void> initCamera() async {
    final cameras = await availableCameras();
    final front = cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.front);

    _controller = CameraController(front, ResolutionPreset.medium);
    await _controller.initialize();

    setState(() => ready = true);
  }

  //register all users into face engine
  Future<void> prepareFaces() async {
    final users = await UserApiService().getUsers();
    await FaceEngineService.registerAllUsers(users);
  }

  //login with face
  Future<void> loginWithFace() async {
    final pic = await _controller.takePicture();

    // Only verify
    final matchedId = await FaceEngineService.verifyFace(pic.path);
    print("📸 Captured image: ${pic.path}");


    if (matchedId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Face not recognized")),
      );
      return;
    }

    final users = await UserApiService().getUsers();
    final user = users.firstWhere((u) => u["Username"] == matchedId);

    // AuthService.setLoggedInUser(user);
    //
    // if (!mounted) return;
    //
    // if (AuthService.isAdmin()) {
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(builder: (_) => const AdminDashboard()),
    //   );
    // } else {
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(builder: (_) => const DashboardPage()),
    //   );
    // }
    AuthService.setLoggedInUser(user);

    print("Logged User: ${user["Username"]}");
    print("Role: ${user["UserRole"]}");

    if (!mounted) return;

    if (AuthService.isAdmin()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminDashboard()),
      );
    }
    else if (AuthService.isLevel2()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardPage()),
      );
    }
    else if (AuthService.isLevel1()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardPage()),
      );
    }
  }


  // @override
  // Widget build(BuildContext context) {
  //   if (!ready) {
  //     return const Scaffold(body: Center(child: CircularProgressIndicator()));
  //   }
  //
  //   return Scaffold(
  //     appBar: AppBar(title: const Text("Face Login")),
  //     body: Column(
  //       children: [
  //         // Expanded(child: CameraPreview(_controller)),
  //         Expanded(
  //           child: Center(
  //             child: AspectRatio(
  //               aspectRatio: _controller.value.aspectRatio,
  //               child: CameraPreview(_controller),
  //             ),
  //           ),
  //         ),
  //
  //         Padding(
  //           padding: const EdgeInsets.all(16),
  //           child: ElevatedButton.icon(
  //             icon: const Icon(Icons.face),
  //             label: const Text("Scan Face"),
  //             onPressed: loginWithFace,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    if (!ready) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [

          /// CAMERA PREVIEW
          Positioned.fill(
            child: CameraPreview(_controller),
          ),

          /// DARK OVERLAY
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.45),
            ),
          ),

          /// FACE FRAME
          Center(
            child: Container(
              width: 260,
              height: 320,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.greenAccent,
                  width: 3,
                ),
              ),
            ),
          ),

          /// TITLE
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Column(
              children: const [
                Icon(Icons.face, size: 50, color: Colors.white),
                SizedBox(height: 10),
                Text(
                  "Face Authentication",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Align your face inside the frame",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          /// SCAN BUTTON
          Positioned(
            bottom: 70,
            left: 40,
            right: 40,
            child: ElevatedButton.icon(
              onPressed: processing ? null : loginWithFace,
              // icon: const Icon(Icons.face_unlock),
              icon: const Icon(Icons.fingerprint),
              label: const Text(
                "Scan Face",
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),

          /// BACK BUTTON
          Positioned(
            top: 50,
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
