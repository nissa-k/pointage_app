import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

// Service pour gérer les utilisateurs
class UserService {
  static Map<String, String> _users = {};

// Charger les utilisateurs
  static Future<void> loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('users');

    if (data != null) {
      final decoded = jsonDecode(data);
      _users = Map<String, String>.from(decoded);
    } else {
      _users = {"admin": "admin"};
      await saveUsers();
    }
  }

// Sauvegarder les utilisateurs
  static Future<void> saveUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_users);
    await prefs.setString('users', encoded);
  }

// Récupérer tous les utilisateurs
  static Map<String, String> getUsers() {
    return _users;
  }

// Vérifier les identifiants de connexion
  static bool login(String nom, String password) {
    if (!_users.containsKey(nom)) return false;
    return _users[nom] == password;
  }
// Vérifier si un utilisateur existe
  static bool userExists(String nom) {
    return _users.containsKey(nom);
  }

// Ajouter un utilisateur
  static Future<void> addUser(String nom, String password) async {
    _users[nom] = password;
    await saveUsers();
  }

// Supprimer un utilisateur (sauf admin)
  static Future<void> removeUser(String nom) async {
    if (nom != "admin") {
      _users.remove(nom);
      await saveUsers();
    }
  }
}