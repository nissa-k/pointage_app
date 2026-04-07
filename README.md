## Description

Cette application mobile a été développée dans le cadre d’un TP d’introduction au développement mobile avec Flutter.

Elle permet aux employés de :
- se connecter
- enregistrer leur heure d’arrivée (pointage)
- consulter leur historique de pointages

Une interface administrateur permet également de gérer les utilisateurs.

Un compte administrateur est disponible par défaut :
- Nom : admin
- Mot de passe : admin

Ce compte permet d’accéder à la gestion des utilisateurs.

---

## Objectifs du projet

- Créer une application Flutter structurée
- Gérer plusieurs écrans avec navigation
- Manipuler la date et l’heure
- Stocker des données localement
- Implémenter une logique métier via des services

---

## Fonctionnalités principales

### Authentification
- Écran de connexion avec nom et mot de passe
- Vérification des identifiants
- Gestion des erreurs (champs vides, utilisateur inconnu, mot de passe incorrect)
- Compte admin par défaut (admin / admin)

### Écran d’accueil
- Message de bienvenue personnalisé
- Bouton pour effectuer un pointage
- Accès à l’historique
- Accès admin si connecté en tant qu’administrateur

### Pointage
- Enregistrement de la date et de l’heure actuelles
- Empêche le double pointage le même jour
- Affichage d’un message de confirmation

### Historique
- Liste des pointages
- Affichage du nom, de la date et de l’heure
- Filtrage :
  - utilisateur : ses pointages
  - admin : tous les pointages

### Administration
- Accessible uniquement avec le compte admin
- Création d’utilisateurs
- Suppression d’utilisateurs
- Sauvegarde persistante

### Thème
- Mode sombre et mode clair
- Sauvegarde du thème choisi
- Persistance après redémarrage

---

## Structure du projet
lib/
│
├── models/
│ └── pointage.dart
│
├── screens/
│ ├── login_screen.dart
│ ├── home_screen.dart
│ ├── history_screen.dart
│ └── admin_screen.dart
│
├── services/
│ ├── pointage_service.dart
│ ├── user_service.dart
│ └── theme_service.dart
│
└── main.dart
---

## Modèle de données

### Pointage

```dart
class Pointage {
  final String nom;
  final DateTime dateTime;
}
```

Contient :
- le nom de l’employé
- la date et l’heure du pointage

---

## Stockage des données

L’application utilise SharedPreferences pour stocker localement :

### Pointages
- Liste sauvegardée en JSON
- Chargement au démarrage

### Utilisateurs
- Stockés sous forme de Map (nom → mot de passe)
- Persistants après redémarrage
- Un utilisateur admin est créé par défaut

### Thème
- Sauvegarde du mode sombre ou clair

---

## Navigation

### Flux principal

Login → Home → Historique

- Le nom de l’utilisateur est transmis entre les écrans
- Navigation via Navigator

---

## Logique métier

La logique est séparée dans des services :

### PointageService
- Ajouter un pointage
- Sauvegarder et charger les données
- Récupérer la liste

### UserService
- Ajouter et supprimer un utilisateur
- Vérifier la connexion
- Sauvegarde persistante

### ThemeService
- Gérer le mode sombre et clair
- Sauvegarder le thème

---

## Gestion des erreurs

- Champs vides interdits
- Vérification utilisateur existant
- Vérification du mot de passe
- Blocage du double pointage
- Messages via SnackBar

---

## Interface utilisateur

- Interface simple et claire
- Utilisation de :
  - Scaffold
  - ListView
  - TextField
  - ElevatedButton
- Mise en page avec espacements (SizedBox)
- Support du mode sombre et clair

---

## Lancement du projet

### Prérequis
- Flutter SDK
- Android Studio
- Émulateur Android

### Commandes


flutter pub get
flutter run
flutter pub get
flutter run


---

## Éléments à rendre

- Projet Flutter complet
- Capture d’écran de l’application
- Capture d’écran du code
- Document explicatif

---

## Conclusion

Cette application respecte les objectifs du TP :

- architecture claire
- séparation logique et interface
- gestion des données persistantes
- navigation fonctionnelle

Des améliorations ont été ajoutées :

- gestion des utilisateurs
- mode sombre et clair
- meilleure gestion des erreurs

---

## Améliorations possibles

- Utilisation de SQLite
- Sécurisation des mots de passe (hash)
- Amélioration de l’interface utilisateur
- Ajout d’un système de rôles plus avancé

# Auteur
Karadag Nissa
