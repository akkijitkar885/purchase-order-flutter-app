import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/user_api_service.dart';
import 'create_user_page.dart';

class ManageUsersPage extends StatefulWidget {
  const ManageUsersPage({super.key});

  @override
  State<ManageUsersPage> createState() => _ManageUsersPageState();
}

class _ManageUsersPageState extends State<ManageUsersPage> {
  List users = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {
    // final data = await AuthService.getAllUsers();
    final data = await UserApiService().getUsers();

    setState(() {
      users = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Users"),
        backgroundColor: Colors.deepPurple,
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final created = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateUserPage()),
          );

          if (created == true) {
            loadUsers(); // refresh list
          }
        },
      ),


      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: users.length,
        itemBuilder: (context, i) {
          final user = users[i];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [

                /// Profile Image
                CircleAvatar(
                  radius: 28,
                  backgroundImage: user['ProfileImage'] != null &&
                      user['ProfileImage'].toString().isNotEmpty
                      ? MemoryImage(base64Decode(user['ProfileImage']))
                      : null,
                  child: user['ProfileImage'] == null ||
                      user['ProfileImage'].toString().isEmpty
                      ? const Icon(Icons.person)
                      : null,
                ),

                const SizedBox(width: 14),

                /// User Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user['Username'],
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text("Role: ${user['UserRole']}"),
                      Text("Client: ${user['Client']}"),
                    ],
                  ),
                ),

                /// Action
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    // later: edit user
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
