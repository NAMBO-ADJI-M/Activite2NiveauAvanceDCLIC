import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_utilisateurs.dart'; // Provider Riverpod pour les endroits
import '../widgets/endroits_list.dart'; // Widget affichant la liste des endroits
import 'ajout_endroit.dart'; // Écran pour ajouter un nouvel endroit

/// Interface principale affichant la liste des endroits préférés.
/// Utilise Riverpod pour observer les données et permet d'ajouter de nouveaux endroits.
class EndroitsInterface extends ConsumerWidget {
  const EndroitsInterface({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Observation de la liste des endroits via le provider
    final endroitsUtilisateur = ref.watch(endroitsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Mes endroits préférés",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
        actions: [
          // Bouton d'ajout : ouvre l'écran AjoutEndroit
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => const AjoutEndroit(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        // Affichage de la liste des endroits via le widget personnalisé
        child: EndroitsList(endroits: endroitsUtilisateur),
      ),
    );
  }
}
