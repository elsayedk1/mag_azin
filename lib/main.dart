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
      home: const HotelsScreen(),
    );
  }
}
class Hotel {
  final String name;
  final String imageUrl;
  const Hotel({required this.name, required this.imageUrl});
}
class HotelsScreen extends StatelessWidget {
  const HotelsScreen({super.key});
  final List<Hotel> hotels = const [
    Hotel(name: "Sharm El Shikh", imageUrl: "assets/image/download.jpeg"),
    Hotel(name: "Alexandria", imageUrl: "assets/image/download (1).jpeg"),
    Hotel(name: "Dahab", imageUrl: "assets/image/download (2).jpeg"),
    Hotel(name: "Marasy", imageUrl: "assets/image/download (3).jpeg"),
    Hotel(name: "Nile", imageUrl: "assets/image/download (6).jpeg"),
    Hotel(name: "Aswan", imageUrl: "assets/image/download (4).jpeg"),
    Hotel(name: "Hurghada", imageUrl: "assets/image/download (5).jpeg"),
    Hotel(name: "Marsa Matrouh", imageUrl: "assets/image/download (7).jpeg"),
  ];

  static const Color navyBlue = Color(0xFF0B3D6B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: navyBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Available Hotels",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final hotel = hotels[index];
                      return HotelCard(hotel: hotel);
                    },
                    childCount: hotels.length,
                  ),
                ),

                const SliverToBoxAdapter(
                  child: SizedBox(height: 16),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HotelCard extends StatelessWidget {
  final Hotel hotel;

  const HotelCard({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // الصورة
          Image.asset(
            hotel.imageUrl,
            fit: BoxFit.cover,
            // لو الصورة مش موجودة وقت التجربة
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey[300],
              child: const Icon(Icons.image_not_supported, color: Colors.grey),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: HotelsScreen.navyBlue,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                hotel.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}