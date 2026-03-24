import 'package:flutter/material.dart';

void main() => runApp(const RappiApp());

class RappiApp extends StatelessWidget {
  const RappiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const RappiHomeScreen(),
    );
  }
}

class RappiHomeScreen extends StatelessWidget {
  const RappiHomeScreen({super.key});

  static const List<String> imagenesRepo = [
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes_exam/refs/heads/main/donals.jfif", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/little-ca.PNG", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/sushi.jfif", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/starbuck.jfif", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/kfc.jpg", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/subway.jfif", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/burguerking.jfif",
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/pizzahut.jfif", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/dominos.jfif", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/tacobell.jfif", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/dairyqueen.jfif",
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/Chili.jfif",
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/Applebee.jfif", 
    "https://raw.githubusercontent.com/ARROYOCARLOS0478/imagenes/refs/heads/main/pandaexpres.jfif",
  ];

  static const List<String> nombres = [
    "McDonald's", "Little Caesars", "Sushi Roll", "Starbucks",
    "KFC", "Subway", "Burger King", "Pizza Hut",
    "Domino's", "Taco Bell", "Dairy Queen", "Chili's",
    "Applebee's", "Panda Express"
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        // Texto en blanco para mejor contraste con el degradado
        title: const Text(
          'Rappi - 14 Negocios - Carlos 6', 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)
        ),
        centerTitle: true,
        // IMPLEMENTACIÓN DEL DEGRADADO
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.yellow,
                Colors.orange,
                Colors.red,
                Colors.pink,
              ],
            ),
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: width > 600 ? 4 : 2, 
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.72,
            ),
            itemCount: 14,
            itemBuilder: (context, index) {
              return RappiCard(
                image: imagenesRepo[index],
                name: nombres[index],
                index: index,
              );
            },
          ),
        ),
      ),
    );
  }
}

class RappiCard extends StatelessWidget {
  final String image;
  final String name;
  final int index;

  const RappiCard({super.key, required this.image, required this.name, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              child: Image.network(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => 
                  const Center(child: Icon(Icons.broken_image, size: 40, color: Colors.grey)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const Text(
                  "Restaurante • 15-25 min",
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
                const SizedBox(height: 5),
                Row(
                  children: List.generate(5, (star) => const Icon(
                    Icons.star, size: 12, color: Colors.orange
                  )),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}