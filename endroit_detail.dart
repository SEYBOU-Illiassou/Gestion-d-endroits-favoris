import 'package:flutter/material.dart';
import '../modele/endroit.dart';

class EndroitDetail extends StatelessWidget {
  const EndroitDetail({super.key, required this.endroit});

  final Endroit endroit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(endroit.nom)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (endroit.image != null) Image.file(endroit.image!, height: 250),
            const SizedBox(height: 20),
            Text(endroit.nom, style: const TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }
}
