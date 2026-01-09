// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'booking_form.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final destinations = const [
    {"name": "Murree", "image": "assets/images/murree.png", "tag": "Queen of Hills"},
    {"name": "Hunza", "image": "assets/images/hunza.png", "tag": "Heaven on Earth"},
    {"name": "Skardu", "image": "assets/images/skardu.png", "tag": "Land of Giants"},
    {"name": "Swat", "image": "assets/images/swat.png", "tag": "Switzerland of East"},
    {"name": "Naran", "image": "assets/images/naran.png", "tag": "Fairy Valley"},
    {"name": "Lahore", "image": "assets/images/lahore.png", "tag": "Cultural Heart"},
    {"name": "Islamabad", "image": "assets/images/islamabad.png", "tag": "Green Capital"},
    {"name": "Karachi", "image": "assets/images/karachi.png", "tag": "City of Lights"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("Discover Pakistan"),
              background: Image.asset("assets/images/hunza.png", fit: BoxFit.cover),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text("Popular Destinations", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF00C4B4))),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.78,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final d = destinations[i];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingForm(destination: d["name"]))),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6))],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: Stack(
                          children: [
                            Image.asset(d["image"]!, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, Colors.black.withOpacity(0.9)],
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 16,
                              left: 16,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(d["name"]!, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                                  Text(d["tag"]!, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                childCount: destinations.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}