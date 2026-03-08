import 'package:flutter/material.dart';
import '../player/session_player_screen.dart';

class AmbienceDetailsScreen extends StatelessWidget {
  final Map ambience;

  const AmbienceDetailsScreen({super.key, required this.ambience});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(ambience["title"])),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            ambience["image"],
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              ambience["title"],
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text("${ambience["tag"]} • ${ambience["duration"]}"),
          ),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "A calming immersive ambience session designed to help you focus and relax.",
            ),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          SessionPlayerScreen(ambience: ambience),
                    ),
                  );
                },
                child: const Text(
                  "Start Session",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
