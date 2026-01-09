// lib/screens/about_screen.dart
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About App"),
        backgroundColor: const Color(0xFF00C4B4), // Light Blue
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF00C4B4), Colors.white],
            stops: [0.0, 0.4],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, offset: const Offset(0, 10))],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(
                    'assets/icons/app_icon.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.travel_explore, size: 80, color: Colors.white);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Discover Pakistan",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF00C4B4)),
              ),
              const Text("Version 1.0.0", style: TextStyle(fontSize: 18, color: Colors.grey)),
              const SizedBox(height: 20),
              const Text(
                "Explore the breathtaking beauty of Pakistan — from snowy mountains to cultural cities. Book your dream trip with ease!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const Divider(height: 60, thickness: 1),
              const Text("Developed with Love by:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(
                "Team Members",
                style: const TextStyle(fontSize: 24, color: Color(0xFF00C4B4), fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              const Text("© 2025 Pakistan Travel App", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}