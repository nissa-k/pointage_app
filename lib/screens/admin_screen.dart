import 'package:flutter/material.dart';
import '../services/user_service.dart';

// Écran d'administration
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

// État du AdminScreen
class _AdminScreenState extends State<AdminScreen> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

// Construire l'interface utilisateur
  @override
  Widget build(BuildContext context) {
    final users = UserService.getUsers();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _nomController,
                  decoration: const InputDecoration(labelText: "Nom"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _passController,
                  decoration: const InputDecoration(labelText: "Mot de passe"),
                ),
                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final nom = _nomController.text.trim();
                      final pass = _passController.text.trim();

                      if (nom.isEmpty || pass.isEmpty) return;

                      await UserService.addUser(nom, pass);

                      _nomController.clear();
                      _passController.clear();

                      setState(() {});
                    },
                    child: const Text("Créer utilisateur"),
                  ),
                ),
              ],
            ),
          ),

          const Divider(),
          Expanded(
            child: ListView(
              children: users.keys.map((user) {
                return ListTile(
                  title: Text(user),
                  trailing: user == "admin"
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            await UserService.removeUser(user);
                            setState(() {});
                          },
                        ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}