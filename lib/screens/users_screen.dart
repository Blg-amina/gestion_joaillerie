import 'package:flutter/material.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController roleController = TextEditingController();

  final List<Map<String, String>> users = [];

  void addUser() {
    setState(() {
      users.add({
        "username": usernameController.text,
        "role": roleController.text,
      });
      usernameController.clear();
      roleController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users & Settings")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(
                labelText: "Role (e.g. Admin, Manager)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: addUser,
              icon: const Icon(Icons.person_add),
              label: const Text("Add User"),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text("Username")),
                    DataColumn(label: Text("Role")),
                  ],
                  rows: users
                      .map(
                        (u) => DataRow(cells: [
                          DataCell(Text(u["username"] ?? "")),
                          DataCell(Text(u["role"] ?? "")),
                        ]),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
