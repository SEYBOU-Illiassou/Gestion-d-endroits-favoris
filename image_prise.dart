import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({super.key, required this.onPhotoSelectionne});

  final void Function(File image) onPhotoSelectionne;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  Future<void> _prendrePhoto() async {
    final picker = ImagePicker();
    final photo = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photo == null) return;

    final imageFile = File(photo.path);
    setState(() {
      _photoSelectionnee = imageFile;
    });

    widget.onPhotoSelectionne(imageFile);
  }

  @override
  Widget build(BuildContext context) {
    if (_photoSelectionnee == null) {
      return TextButton.icon(
        onPressed: _prendrePhoto,
        icon: const Icon(Icons.camera),
        label: const Text('Prendre photo'),
      );
    }

    return GestureDetector(
      onTap: _prendrePhoto,
      child: Image.file(
        _photoSelectionnee!,
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
      ),
    );
  }
}
