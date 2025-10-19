import 'package:activite2avance/vue/endroits_interface.dart'; // Écran principal de l'application
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Riverpod pour la gestion d'état

/// Point d'entrée de l'application.
/// Le widget [ProviderScope] est nécessaire pour activer Riverpod dans toute l'app.
void main() {
  runApp(
    const ProviderScope(
      child: MonApplication(),
    ),
  );
}

/// Widget racine de l'application.
/// Définit le thème global et le point de départ de l'interface.
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mes Endroits préférés', // Titre utilisé par Android pour le multitâche

      // Définition du thème global
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), // Palette de couleurs
        fontFamily: 'Poppins', // Police personnalisée (doit être déclarée dans pubspec.yaml)
      ),

      debugShowCheckedModeBanner: false, // Supprime le bandeau "debug" en haut à droite

      home: const EndroitsInterface(), // Écran principal affiché au lancement
    );
  }
}
