import 'package:flutter/material.dart';
import '../services/pointage_service.dart';
import 'package:intl/intl.dart';

// Écran d'historique
class HistoryScreen extends StatelessWidget {
  final String nom;
  final bool isAdmin;

  const HistoryScreen({
    super.key,
    required this.nom,
    required this.isAdmin,
  });

// Construire l'interface utilisateur
  @override
  Widget build(BuildContext context) {

    final pointages = isAdmin
        ? PointageService.getPointages()
        : PointageService.getPointages()
            .where((p) => p.nom == nom)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(isAdmin ? "Historique (Admin)" : "Historique"),
        centerTitle: true,
      ),
      body: pointages.isEmpty
          ? const Center(child: Text("Aucun pointage"))
          : ListView.builder(
              itemCount: pointages.length,
              itemBuilder: (context, index) {
                final p = pointages[index];

                final date =
                    DateFormat('dd/MM/yyyy').format(p.dateTime);
                final heure =
                    DateFormat('HH:mm:ss').format(p.dateTime);

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(
                      p.nom,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text("$date - $heure"),
                  ),
                );
              },
            ),
    );
  }
}