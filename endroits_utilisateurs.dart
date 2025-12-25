import 'dart:io';
import 'package:flutter_riverpod/legacy.dart';
import '../modele/endroit.dart';

class EndroitsUtilisateur extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateur() : super(const []);

  void ajoutEndroit(String nom, File? image) {
    final nouvelEndroit = Endroit(nom: nom, image: image);
    state = [nouvelEndroit, ...state];
  }
}

final endroitsProvider =
    StateNotifierProvider<EndroitsUtilisateur, List<Endroit>>(
      (ref) => EndroitsUtilisateur(),
    );
