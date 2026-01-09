// lib/screens/favorites_screen.dart
import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  final favorites = const [
    {"name": "Murree", "image": "assets/images/murree.png"},
    {"name": "Hunza", "image": "assets/images/hunza.png"},
    {"name": "Skardu", "image": "assets/images/skardu.png"},
    {"name": "Swat", "image": "assets/images/swat.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
        backgroundColor: const Color(0xFF00C4B4), // Light Blue
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favorites.length,
        itemBuilder: (context, i) {
          return Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  favorites[i]["image"]!,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                favorites[i]["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: const Text("Pakistan's Beauty"),
              trailing: const Icon(Icons.favorite, color: Colors.red, size: 28),
            ),
          );
        },
      ),
    );
  }
}