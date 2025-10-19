import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../providers/endroits_utilisateurs.dart';
import '../widgets/image_prise.dart';

/// Widget permettant à l'utilisateur d'ajouter un nouvel endroit.
/// Il combine saisie de texte, prise de photo, géolocalisation et enregistrement via Riverpod.
class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController(); // Contrôleur pour le champ de texte
  File? _imageSelectionnee; // Image capturée par l'utilisateur
  double? _latitude; // Coordonnée GPS
  double? _longitude;
  bool _chargementPosition = false; // Indicateur de chargement pour la géolocalisation

  /// Méthode pour récupérer la position GPS actuelle de l'utilisateur.
  /// Elle gère les permissions et affiche des messages d'erreur si nécessaire.
  Future<void> _recupererPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Activez le GPS pour enregistrer l'endroit.")),
      );
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever || permission == LocationPermission.denied) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Permission de localisation refusée.")),
      );
      return;
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );

    setState(() {
      _latitude = position.latitude;
      _longitude = position.longitude;
    });
  }

  /// Méthode appelée lors du clic sur le bouton "Ajouter".
  /// Elle vérifie les champs, récupère la position, puis enregistre l'endroit via Riverpod.
  Future<void> _enregistreEndroit() async {
    final nomSaisi = _nomController.text.trim();
    if (nomSaisi.isEmpty || _imageSelectionnee == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez saisir un nom et sélectionner une image.")),
      );
      return;
    }

    setState(() => _chargementPosition = true);
    await _recupererPosition();
    setState(() => _chargementPosition = false);

    ref.read(endroitsProvider.notifier).ajoutEndroit(
      nom: nomSaisi,
      image: _imageSelectionnee,
      latitude: _latitude,
      longitude: _longitude,
    );

    if (!mounted) return;
    Navigator.of(context).pop(); // Retour à l'écran précédent
  }

  @override
  void dispose() {
    _nomController.dispose(); // Libération du contrôleur
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Ajout d'un nouveau endroit",
          style: TextStyle(
            fontFamily: 'poppins',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Champ de saisie du nom
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: "Nom de l'endroit"),
            ),
            const SizedBox(height: 10),

            // Widget personnalisé pour la prise de photo
            ImagePrise(
              onPhotoSelectionne: (image) {
                setState(() {
                  _imageSelectionnee = image;
                });
              },
            ),
            const SizedBox(height: 10),

            // Affichage de la position ou d'un indicateur de chargement
            if (_chargementPosition)
              const CircularProgressIndicator()
            else if (_latitude != null && _longitude != null)
              Text(
                "Position actuelle :\nLatitude : ${_latitude!.toStringAsFixed(4)}\nLongitude : ${_longitude!.toStringAsFixed(4)}",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),

            const SizedBox(height: 20),

            // Bouton pour enregistrer l'endroit
            ElevatedButton.icon(
              onPressed: _chargementPosition ? null : _enregistreEndroit,
              icon: const Icon(Icons.add_location),
              label: const Text("Ajouter un nouveau endroit"),
            ),
          ],
        ),
      ),
    );
  }
}
