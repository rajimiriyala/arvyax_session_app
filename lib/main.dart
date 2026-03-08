import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'features/ambience/ambience_details_screen.dart';
import 'shared/widgets/mini_player.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/journal/journal_history_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('journal');

  runApp(const ArvyaXApp());
}

class ArvyaXApp extends StatelessWidget {
  const ArvyaXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ArvyaX',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List ambiences = [];
  List filteredAmbiences = [];

  String selectedTag = "All";
  String searchQuery = "";
  bool sessionActive = false;
  String currentAmbience = "";

  @override
  void initState() {
    super.initState();
    loadAmbiences();
    sessionActive = true;
    currentAmbience = "Forest Focus";
  }

  Future<void> loadAmbiences() async {
    final data = await rootBundle.loadString('assets/data/ambiences.json');

    final jsonResult = json.decode(data);

    setState(() {
      ambiences = jsonResult['ambiences'];
      filteredAmbiences = ambiences;
    });
  }

  void filterAmbiences() {
    setState(() {
      filteredAmbiences = ambiences.where((item) {
        final matchesSearch = item["title"].toLowerCase().contains(
          searchQuery.toLowerCase(),
        );

        final matchesTag = selectedTag == "All" || item["tag"] == selectedTag;

        return matchesSearch && matchesTag;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ambiences"),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const JournalHistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: sessionActive
          ? MiniPlayer(
              title: currentAmbience,
              isPlaying: true,
              onTap: () {},
              onPlayPause: () {},
            )
          : null,

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search ambiences",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                searchQuery = value;
                filterAmbiences();
              },
            ),
          ),

          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: ["All", "Focus", "Calm", "Sleep", "Reset"]
                  .map(
                    (tag) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: ChoiceChip(
                        label: Text(tag),
                        selected: selectedTag == tag,
                        onSelected: (selected) {
                          selectedTag = tag;
                          filterAmbiences();
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),

          Expanded(
            child: filteredAmbiences.isEmpty
                ? const Center(child: Text("No ambiences found"))
                : ListView.builder(
                    itemCount: filteredAmbiences.length,
                    itemBuilder: (context, index) {
                      final item = filteredAmbiences[index];

                      return Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(10),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AmbienceDetailsScreen(ambience: item),
                              ),
                            );
                          },
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item["image"],
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            item["title"],
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            "${item["tag"]} • ${item["duration"]}",
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
