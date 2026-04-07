import 'package:flutter/material.dart';
import '../models/pointage.dart';
import '../services/pointage_service.dart';
import 'history_screen.dart';
import 'admin_screen.dart';
import '../services/theme_service.dart';

// Écran d'accueil
class HomeScreen extends StatefulWidget {
  final String nom;

  const HomeScreen({super.key, required this.nom});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// État du HomeScreen
class _HomeScreenState extends State<HomeScreen> {

  void _pointer() async {
    if (widget.nom == "admin") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("L'administrateur ne peut pas pointer")),
      );
      return;
    }

// Vérifier si l'utilisateur a déjà pointé aujourd'hui
    final now = DateTime.now();
    final dejaPointe = PointageService.getPointages().any((p) =>
        p.nom == widget.nom &&
        p.dateTime.day == now.day &&
        p.dateTime.month == now.month &&
        p.dateTime.year == now.year);

    if (dejaPointe) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Déjà pointé aujourd'hui")),
      );
      return;
    }

    await PointageService.ajouterPointage(
      Pointage(nom: widget.nom, dateTime: now),
    );

// Afficher une confirmation
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Pointage enregistré")),
    );
  }

// Naviguer vers l'écran d'historique
  void _goHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryScreen(
          nom: widget.nom,
          isAdmin: widget.nom == "admin",
        ),
      ),
    );
  }

// Fonction de déconnexion
  void _logout() {
    Navigator.pop(context);
  }

// Construire l'interface utilisateur
  @override
  Widget build(BuildContext context) {
    final isAdmin = widget.nom == "admin";

    return Scaffold(
      appBar: AppBar(
      title: const Text("Accueil"),
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: () {
            ThemeService.toggleTheme();
          },
          icon: const Icon(Icons.brightness_6),
        ),
        IconButton(
          onPressed: _logout,
          icon: const Icon(Icons.logout),
        ),
     ],
  ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            const SizedBox(height: 120),

            Text(
              "Bienvenue ${widget.nom}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w300,
              ),
            ),

            const SizedBox(height: 50),

            if (!isAdmin)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _pointer,
                  child: const Text("SE POINTER"),
                ),
              ),

            if (!isAdmin) const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _goHistory,
                child: const Text("HISTORIQUE"),
              ),
            ),

            if (isAdmin) ...[
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AdminScreen(),
                      ),
                    );
                  },
                  child: const Text("ADMIN"),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}