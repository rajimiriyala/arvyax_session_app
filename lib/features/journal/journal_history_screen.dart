import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class JournalHistoryScreen extends StatelessWidget {
  const JournalHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('journal');

    final entries = box.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Journal History")),

      body: entries.isEmpty
          ? const Center(
              child: Text("No reflections yet. Start a session to begin."),
            )
          : ListView.builder(
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final item = entries[index];

                return ListTile(
                  title: Text(item["ambience"]),

                  subtitle: Text(
                    "${item["mood"]} • ${item["text"]}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  trailing: Text(item["date"].substring(0, 10)),
                );
              },
            ),
    );
  }
}
