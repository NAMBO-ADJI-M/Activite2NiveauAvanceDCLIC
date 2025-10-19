// lib/widgets/endroits_list.dart

import 'package:flutter/material.dart';
import '../modele/endroit.dart'; // Modèle de données
import '../vue/endroit_detail.dart'; // Écran de détail

/// Widget affichant une liste d'endroits.
/// Si la liste est vide, un message d'information est affiché.
class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;

  const EndroitsList({
    super.key,
    required this.endroits,
  });

  @override
  Widget build(BuildContext context) {
    // Si la liste est vide, afficher un message
    if (endroits.isEmpty) {
      return const Center(
        child: Text(
          "Aucun endroit enregistré pour le moment.",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    // Sinon, afficher la liste des endroits
    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (ctx, index) {
        final endroit = endroits[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: ListTile(
            leading: endroit.image != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.file(
                      endroit.image!,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  )
                : const Icon(Icons.image_not_supported, size: 40),
            title: Text(
              endroit.nom,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: (endroit.latitude != null && endroit.longitude != null)
                ? Text(
                    "Lat: ${endroit.latitude!.toStringAsFixed(4)}, Long: ${endroit.longitude!.toStringAsFixed(4)}",
                    style: const TextStyle(fontSize: 12),
                  )
                : const Text("Coordonnées non disponibles"),
            onTap: () {
              // Navigation vers l'écran de détail
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => EndroitDetail(endroit: endroit),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
