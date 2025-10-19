import 'package:flutter/material.dart';
import '../modele/endroit.dart';

/// Écran de détail affichant les informations d'un [Endroit] sélectionné.
/// Affiche l'image, le nom et les coordonnées GPS si disponibles.
class EndroitDetail extends StatelessWidget {
  final Endroit endroit;

  const EndroitDetail({
    super.key,
    required this.endroit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          endroit.nom,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 600, // Limite la largeur pour éviter les débordements
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Affichage de l'image si disponible
                    endroit.image != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              endroit.image!,
                              fit: BoxFit.contain,
                              width: constraints.maxWidth,
                            ),
                          )
                        : const Icon(Icons.image_not_supported, size: 100),
                    const SizedBox(height: 20),

                    // Nom de l'endroit
                    Text(
                      endroit.nom,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                    const SizedBox(height: 10),

                    // Coordonnées GPS si disponibles
                    (endroit.latitude != null && endroit.longitude != null)
                        ? Text(
                            "Latitude : ${endroit.latitude!.toStringAsFixed(4)}\nLongitude : ${endroit.longitude!.toStringAsFixed(4)}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          )
                        : const Text("Coordonnées non disponibles"),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
