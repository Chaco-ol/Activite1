import 'package:flutter/material.dart';
import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'grille_emission.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final EmissionController _controller = EmissionController();

  @override
  void initState() {
    super.initState();
    _controller.loadEmissions(); // charger les données
  }

  void _naviguerVersDetail(Emission emission) {
    final emissionChoisie = _controller.onEmissionSelected(emission);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(emission: emissionChoisie),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Vos émissions en streaming",
          style: TextStyle(fontSize: 15),
        ),
        leading: Icon(Icons.search),
        actions: [Icon(Icons.menu)],
        backgroundColor: Colors.amber,
      ),
      body: GrilleEmissions(
        emissions: _controller.getEmissions(),
        onTap: _naviguerVersDetail,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}