import 'dart:math';
//import 'dart:nativewrappers/_internal/vm/lib/ffi_patch.dart';

import 'package:flutter/material.dart';
//import 'package:responsive_grid/responsive_grid.dart'; 

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MapremierePage(),
    );
  }
}

class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

class _MapremierePageState extends State<MapremierePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Vos émission en streaming",style: TextStyle(fontSize: 15),),
        leading: Icon(Icons.search),
        actions: [Icon(Icons.menu)],
        backgroundColor: Colors.amber,
      ),
      body: Column(
        children: [
          Expanded(child: PartieGrilleImage()),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'profil'
          )
        ],
      ),
    );
  }
}

class IdentificationStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AlbumStreaming(
              chaineRadio: chaineRadio,
              imageStream: imageStream,
              nomStream: nomStream,
              tagStream: tagStream,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 5,
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: tagStream,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                child: Image.asset(
                  imageStream,
                  width: double.infinity,
                  height: 120,          // ✅ hauteur fixe pour toutes les images
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nomStream, style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  )),
                  Text(chaineRadio, style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
}


class PartieGrilleImage extends StatelessWidget {
  const PartieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,        
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      padding: EdgeInsets.all(10),
      childAspectRatio: 0.85,
      children: [
        IdentificationStreaming(
          tagStream: 'documentaire',
          imageStream: 'assets/images/documentaire.png',
          nomStream: 'Documentaires',
          chaineRadio: 'Radio 4'
        ),
        IdentificationStreaming(
          tagStream: 'mode',
          imageStream: 'assets/images/mode.png',
          nomStream: 'Tendances Mode',
          chaineRadio: 'Radio 3'
        ),
        IdentificationStreaming(
          tagStream: 'enquete',
          imageStream: 'assets/images/enquete.png',
          nomStream: 'Enquêtes Criminelles',
          chaineRadio: 'Radio 2'
        ),
        IdentificationStreaming(
          tagStream: 'foot',
          imageStream: 'assets/images/foot.png',
          nomStream: 'Match de Foot',
          chaineRadio: 'Radio 5'
        ),
        IdentificationStreaming(
          tagStream: 'meteo',
          imageStream: 'assets/images/meteo.png',
          nomStream: 'Streaming Météo',
          chaineRadio: 'Radio 1'
        ),
        IdentificationStreaming(
          tagStream: 'news',
          imageStream: 'assets/images/news.png',
          nomStream: 'Que des news',
          chaineRadio: 'Radio 4'
        ),
      ],
    );
  }
}

class AlbumStreaming extends StatelessWidget {
  final String imageStream;
  final String nomStream;
  final String chaineRadio;
  final String tagStream;

  const AlbumStreaming({
    super.key,
    required this.chaineRadio,
    required this.imageStream,
    required this.nomStream,
    required this.tagStream,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        forceMaterialTransparency: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [Icon(Icons.favorite, color: Colors.red)],
      ),
      body: Column(
        children: [
          Hero(
            tag: tagStream,
            child: Image.asset(
              imageStream,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.purple
            ),
            child: Column(
              children: [
                Text(nomStream, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,color: Colors.white)),
                Text(chaineRadio, style: TextStyle(color: Colors.grey,fontSize: 18)),
              ],
            ),
          ),
          SizedBox(height: 15),
          Detail(),
          Detail(),
          Detail(),
        ],
      ),
    );
  }
}

class Detail extends StatefulWidget {
  const Detail({super.key});

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {

  Random random=Random();
  late int chiffre;
  late int mois;
  late int jour;
  int annee=2025;
  
  @override
  void initState(){
    super.initState();
    chiffre = random.nextInt(10)+1;
    mois = random.nextInt(12)+1;
    jour = random.nextInt(30)+1;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Diffusion $chiffre"),
          Icon(Icons.volume_up),
          Text("Date : $annee-$mois-$jour")
        ],
      ),
    );
  }
}