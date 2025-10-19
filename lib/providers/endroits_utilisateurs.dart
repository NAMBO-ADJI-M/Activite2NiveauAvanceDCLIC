import 'dart:io'; // Pour manipuler les fichiers image
import 'package:flutter_riverpod/legacy.dart'; // Riverpod pour la gestion d'état
import '../modele/endroit.dart'; // Modèle de données représentant un endroit

/// Classe qui gère la liste des endroits enregistrés par l'utilisateur.
/// Elle étend [StateNotifier] pour permettre une gestion réactive de l'état.
class EndroitsUtilisateur extends StateNotifier<List<Endroit>> {
  // Initialisation avec une liste vide
  EndroitsUtilisateur() : super(const []);

  /// Méthode pour ajouter un nouvel endroit à la liste.
  /// Elle crée une instance de [Endroit] et met à jour l'état.
  void ajoutEndroit({
    required String nom,
    File? image,
    double? latitude,
    double? longitude,
  }) {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
      latitude: latitude,
      longitude: longitude,
    );

    // Mise à jour de l'état : ajout en tête de liste
    state = [nouvelEndroit, ...state];
  }
}

/// Provider global accessible dans toute l'application.
/// Il expose la liste des endroits et permet de la modifier via [EndroitsUtilisateur].
final endroitsProvider =
    StateNotifierProvider<EndroitsUtilisateur, List<Endroit>>(
  (ref) => EndroitsUtilisateur(),
);
