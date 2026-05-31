import 'package:flutter/material.dart';
import '../models/emission.dart';

class DetailPage extends StatelessWidget {
  final Emission emission;

  const DetailPage({
    super.key,
    required this.emission,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        forceMaterialTransparency: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [Icon(Icons.favorite, color: Colors.red)],
      ),
      body: Column(
        children: [
          Hero(
            tag: emission.tag,
            child: Image.asset(
              emission.image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            color: Colors.purple,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(emission.nom,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(emission.chaine,
                  style: TextStyle(color: Colors.grey, fontSize: 18),
                ),
              ],
            ),
          ),
          // Liste des diffusions
          Expanded(
            child: ListView.builder(
              itemCount: emission.diffusions.length,
              itemBuilder: (context, index) {
                final diffusion = emission.diffusions[index];
                return ListTile(
                  leading: Text('Diffusion ${diffusion.numero}'),
                  title: Icon(Icons.volume_up),
                  trailing: Text('Date: ${diffusion.date}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}