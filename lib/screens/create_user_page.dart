import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/user_api_service.dart';

class CreateUserPage extends StatefulWidget {
  const CreateUserPage({super.key});

  @override
  State<CreateUserPage> createState() => _CreateUserPageState();
}

class _CreateUserPageState extends State<CreateUserPage> {
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final clientCtrl = TextEditingController(text: "110");

  String selectedRole = "admin";
  File? imageFile;

  bool loading = false;

  final picker = ImagePicker();

  Future<void> pickFromCamera() async {
    final xfile = await picker.pickImage(source: ImageSource.camera);
    if (xfile != null) {
      setState(() => imageFile = File(xfile.path));
    }
  }

  Future<void> pickFromGallery() async {
    final xfile = await picker.pickImage(source: ImageSource.gallery);
    if (xfile != null) {
      setState(() => imageFile = File(xfile.path));
    }
  }

  Future<void> saveUser() async {
    if (usernameCtrl.text.isEmpty || passwordCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Username & password required")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      String base64Image = "";

      if (imageFile != null) {
        final bytes = await imageFile!.readAsBytes();
        base64Image = base64Encode(bytes);
      }

      await UserApiService().createUser(
        username: usernameCtrl.text.trim(),
        password: passwordCtrl.text.trim(),
        role: selectedRole,
        clientCode: clientCtrl.text.trim(),
        profileImageBase64: base64Image,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User created successfully")),
      );

      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create User")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickFromCamera,
              child: CircleAvatar(
                radius: 60,
                backgroundImage:
                imageFile != null ? FileImage(imageFile!) : null,
                child: imageFile == null
                    ? const Icon(Icons.camera_alt, size: 40)
                    : null,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton.icon(
                  icon: const Icon(Icons.camera),
                  label: const Text("Camera"),
                  onPressed: pickFromCamera,
                ),
                TextButton.icon(
                  icon: const Icon(Icons.image),
                  label: const Text("Gallery"),
                  onPressed: pickFromGallery,
                ),
              ],
            ),

            TextField(
              controller: usernameCtrl,
              decoration: const InputDecoration(labelText: "Username"),
            ),
            TextField(
              controller: passwordCtrl,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            TextField(
              controller: clientCtrl,
              decoration: const InputDecoration(labelText: "Client"),
            ),

            DropdownButtonFormField<String>(
              value: selectedRole,
              decoration: const InputDecoration(labelText: "Role"),
              items: const [
                DropdownMenuItem(value: "admin", child: Text("Admin")),
                DropdownMenuItem(value: "L1", child: Text("Level 1")),
                DropdownMenuItem(value: "L2", child: Text("Level 2")),
              ],
              onChanged: (v) => setState(() => selectedRole = v!),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : saveUser,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Save User"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
