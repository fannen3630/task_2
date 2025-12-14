import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Poke App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const PokemonGridScreen(),
    );
  }
}

class PokemonGridScreen extends StatelessWidget {
  const PokemonGridScreen({super.key});

  final List<Map<String, String>> pokemonData = const [
    {'name': 'Bulbasaur', 'imageUrl': 'https://placehold.co/150x150/ffffff/000000?text=Bulbasaur'},
    {'name': 'Ivysaur', 'imageUrl': 'https://placehold.co/150x150/ffffff/000000?text=Ivysaur'},
    {'name': 'Venusaur', 'imageUrl': 'https://placehold.co/150x150/ffffff/000000?text=Venusaur'},
    {'name': 'Charmander', 'imageUrl': 'https://placehold.co/150x150/ffffff/000000?text=Charmander'},
    {'name': 'Charmeleon', 'imageUrl': 'https://placehold.co/150x150/ffffff/000000?text=Charmeleon'},
    {'name': 'Charizard', 'imageUrl': 'https://placehold.co/150x150/ffffff/000000?text=Charizard'},
    {'name': 'Squirtle', 'imageUrl': 'https://placehold.co/150x150/ffffff/000000?text=Squirtle'},
    {'name': 'Wartortle', 'imageUrl': 'https://placehold.co/150x150/ffffff/000000?text=Wartortle'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Poke App'),
        backgroundColor: Colors.cyan[500],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: pokemonData.map((pokemon) {
                return PokemonGridItem(
                  name: pokemon['name']!,
                  imageUrl: pokemon['imageUrl']!,
                );
              }).toList(),
            ),
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: Colors.cyan[500],
              child: const Icon(Icons.refresh),
            ),
          ),
        ],
      ),
    );
  }
}

class PokemonGridItem extends StatelessWidget {
  final String name;
  final String imageUrl;

  const PokemonGridItem({
    required this.name,
    required this.imageUrl,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(
                imageUrl,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.error));
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0),
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}