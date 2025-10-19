// lib/modele/endroit.dart

import 'dart:io'; // Permet de manipuler des fichiers locaux, ici pour les images
import 'package:uuid/uuid.dart'; // Génère des identifiants uniques

/// Modèle représentant un endroit enregistré par l'utilisateur.
/// Chaque endroit possède un nom, une image facultative, et des coordonnées GPS.
class Endroit {
  static const Uuid uuid = Uuid(); // Instance statique pour générer des UUID

  final String id; // Identifiant unique généré automatiquement
  final String nom; // Nom de l'endroit saisi par l'utilisateur
  final File? image; // Image prise par l'utilisateur (optionnelle)
  final double? latitude; // Latitude GPS (optionnelle)
  final double? longitude; // Longitude GPS (optionnelle)

  /// Constructeur de l'endroit.
  /// Le champ [id] est généré automatiquement à l'aide de la bibliothèque uuid.
  Endroit({
    required this.nom,
    this.image,
    this.latitude,
    this.longitude,
  }) : id = uuid.v4(); // Génération automatique de l'identifiant
}
