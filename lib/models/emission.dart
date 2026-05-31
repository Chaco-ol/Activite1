
import 'package:activite1/models/diffusion.dart';

class Emission {
  final String tag;
  final String image;
  final String nom;
  final String chaine;
  final List<Diffusion> diffusions;

  Emission({
    required this.tag,
    required this.image,
    required this.nom,
    required this.chaine,
    required this.diffusions,
  });
}