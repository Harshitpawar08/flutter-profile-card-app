import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileCard(),
    );
  }
}

// Step 1: Stateless widget named ProfileCard -> Scaffold -> body -> Center
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  // Small white box used in the Row (Age, City, Year)
  Widget infoBox(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // Step 2: Container width 280, padding 16, blue colour, rounded corners
        child: Container(
          width: 280,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.deepPurple, // Bonus: change to Colors.deepPurple
            borderRadius: BorderRadius.circular(16),
          ),
          // Step 3: Column with two Text widgets
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Harshit Pawar',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Flutter',
                style: TextStyle(fontSize: 14, color: Colors.white70),
              ),
              const SizedBox(height: 20),
              // Step 4: Row with three Text items using spaceEvenly
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  infoBox('18'),
                  infoBox('Mumbai'),
                  infoBox('2026'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
