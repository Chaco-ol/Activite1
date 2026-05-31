import 'package:flutter/material.dart';
import '../models/emission.dart';
import 'carte_emission.dart';

class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final Function(Emission) onTap;

  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      padding: EdgeInsets.all(10),
      childAspectRatio: 0.85,
      children: emissions.map((emission) {
        return CarteEmission(
          emission: emission,
          onTap: () => onTap(emission),
        );
      }).toList(),
    );
  }
}