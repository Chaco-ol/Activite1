import 'dart:math';
import '../models/emission.dart';
import '../models/diffusion.dart';

class EmissionController {
  // Liste privée
  final List<Emission> _emissions = [];
  final Random _random = Random();

  // Charger les données mockées
  void loadEmissions() {
    _emissions.clear();
    _emissions.addAll([
      Emission(
        tag: 'documentaire',
        image: 'assets/images/documentaire.png',
        nom: 'Documentaires',
        chaine: 'Radio 4',
        diffusions: _genererDiffusions(),
      ),
      Emission(
        tag: 'mode',
        image: 'assets/images/mode.png',
        nom: 'Tendances Mode',
        chaine: 'Radio 3',
        diffusions: _genererDiffusions(),
      ),
      Emission(
        tag: 'enquete',
        image: 'assets/images/enquete.png',
        nom: 'Enquêtes Criminelles',
        chaine: 'Radio 2',
        diffusions: _genererDiffusions(),
      ),
      Emission(
        tag: 'foot',
        image: 'assets/images/foot.png',
        nom: 'Match de Foot',
        chaine: 'Radio 5',
        diffusions: _genererDiffusions(),
      ),
      Emission(
        tag: 'meteo',
        image: 'assets/images/meteo.png',
        nom: 'Streaming Météo',
        chaine: 'Radio 1',
        diffusions: _genererDiffusions(),
      ),
      Emission(
        tag: 'news',
        image: 'assets/images/news.png',
        nom: 'Que des news',
        chaine: 'Radio 4',
        diffusions: _genererDiffusions(),
      ),
    ]);
  }

  // Générer des diffusions aléatoires
  List<Diffusion> _genererDiffusions() {
    List<Diffusion> liste = [];
    for (int i = 1; i <= 5; i++) {
      liste.add(Diffusion(
        numero: _random.nextInt(10) + 1,
        date: '2023-${_random.nextInt(12) + 1}-${_random.nextInt(28) + 1}',
      ));
    }
    return liste;
  }

  // Obtenir la liste
  List<Emission> getEmissions() {
    return List.unmodifiable(_emissions);
  }

  // Emission sélectionnée
  Emission onEmissionSelected(Emission emission) {
    return emission;
  }
}