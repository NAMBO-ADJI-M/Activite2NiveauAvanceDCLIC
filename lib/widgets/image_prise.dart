import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

/// Widget permettant à l'utilisateur de prendre une photo.
/// Une fois la photo capturée, elle est affichée et transmise au parent via un callback.
class ImagePrise extends StatefulWidget {
  final void Function(File image) onPhotoSelectionne; // Callback vers le parent

  const ImagePrise({super.key, required this.onPhotoSelectionne});

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee; // Stocke la photo capturée

  /// Méthode pour lancer la caméra et récupérer la photo.
  /// Si l'utilisateur annule, rien n'est modifié.
  Future<void> _prendrePhoto() async {
    final imagePicker = ImagePicker();
    final photoPrise = await imagePicker.pickImage(source: ImageSource.camera);

    if (photoPrise == null) return;

    setState(() {
      _photoSelectionnee = File(photoPrise.path);
    });

    // Transmet l'image au parent via le callback
    widget.onPhotoSelectionne(_photoSelectionnee!);
  }

  @override
  Widget build(BuildContext context) {
    // Si aucune photo n'est prise, afficher un bouton
    // Sinon, afficher l'image avec possibilité de la retaper
    return _photoSelectionnee == null
        ? TextButton.icon(
            icon: const Icon(Icons.camera),
            label: const Text("Prendre photo"),
            onPressed: _prendrePhoto,
          )
        : GestureDetector(
            onTap: _prendrePhoto,
            child: Image.file(
              _photoSelectionnee!,
              width: double.infinity, // Responsive horizontal
              height: 250, // Hauteur fixe
              fit: BoxFit.cover, // Remplissage avec rognage si nécessaire
            ),
          );
  }
}
