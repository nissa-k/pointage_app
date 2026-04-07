import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../services/user_service.dart';

// Écran de connexion
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

// Créer l'état du widget
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// État du LoginScreen
class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

// Fonction de connexion
  void _login() {
    final nom = _nomController.text.trim();
    final password = _passwordController.text.trim();

// Validation des champs
    if (nom.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Champs requis")),
      );
      return;
    }

// Vérification de l'utilisateur
    if (!UserService.userExists(nom)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Utilisateur inconnu")),
      );
      return;
    }

// Vérification du mot de passe
    if (!UserService.login(nom, password)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mot de passe incorrect")),
      );
      return;
    }

// Naviguer vers l'écran d'accueil
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(nom: nom),
      ),
    );
  }

// Construire l'interface utilisateur
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "POINTAGE",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w300,
              ),
            ),

            const SizedBox(height: 50),

            TextField(
              controller: _nomController,
              decoration: const InputDecoration(
                labelText: "Nom",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Mot de passe",
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: 150,
              height: 45,
              child: ElevatedButton(
                onPressed: _login,
                child: const Text("Connexion"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}