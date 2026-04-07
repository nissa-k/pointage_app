class Pointage {
  final String nom;
  final DateTime dateTime;

// Constructeur
  Pointage({
    required this.nom,
    required this.dateTime,
  });

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'dateTime': dateTime.toIso8601String(),
    };
  }

// Créer un Pointage à partir d'un JSON
  factory Pointage.fromJson(Map<String, dynamic> json) {
    return Pointage(
      nom: json['nom'],
      dateTime: DateTime.parse(json['dateTime']),
    );
  }
}