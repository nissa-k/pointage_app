import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/pointage.dart';

// Service pour gérer les pointages
class PointageService {
  static List<Pointage> _pointages = [];

// Charger les pointages
  static Future<void> loadPointages() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('pointages');

    if (data != null) {
      final List decoded = jsonDecode(data);
      _pointages = decoded
          .map((e) => Pointage.fromJson(e))
          .toList();
    }
  }

// Sauvegarder les pointages
  static Future<void> savePointages() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded =
        jsonEncode(_pointages.map((e) => e.toJson()).toList());
    await prefs.setString('pointages', encoded);
  }

// Récupérer tous les pointages
  static List<Pointage> getPointages() {
    return _pointages;
  }

// Ajouter un pointage
  static Future<void> ajouterPointage(Pointage p) async {
    _pointages.add(p);
    await savePointages();
  }
}