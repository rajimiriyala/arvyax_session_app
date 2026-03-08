import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ReflectionScreen extends StatefulWidget {
  final String ambienceTitle;

  const ReflectionScreen({super.key, required this.ambienceTitle});

  @override
  State<ReflectionScreen> createState() => _ReflectionScreenState();
}

class _ReflectionScreenState extends State<ReflectionScreen> {
  final TextEditingController controller = TextEditingController();

  String selectedMood = "Calm";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reflection")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "What is gently present with you right now?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: controller,
              maxLines: 5,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Write your reflection...",
              ),
            ),

            const SizedBox(height: 20),

            const Text("Mood", style: TextStyle(fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: ["Calm", "Grounded", "Energized", "Sleepy"]
                  .map(
                    (mood) => ChoiceChip(
                      label: Text(mood),
                      selected: selectedMood == mood,
                      onSelected: (_) {
                        setState(() {
                          selectedMood = mood;
                        });
                      },
                    ),
                  )
                  .toList(),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Save Reflection"),
                onPressed: () {
                  final box = Hive.box('journal');

                  box.add({
                    "text": controller.text,
                    "mood": selectedMood,
                    "ambience": widget.ambienceTitle,
                    "date": DateTime.now().toString(),
                  });

                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
