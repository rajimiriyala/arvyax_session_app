import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../journal/reflection_screen.dart';

class SessionPlayerScreen extends StatefulWidget {
  final Map ambience;

  const SessionPlayerScreen({super.key, required this.ambience});

  @override
  State<SessionPlayerScreen> createState() => _SessionPlayerScreenState();
}

class _SessionPlayerScreenState extends State<SessionPlayerScreen> {
  final AudioPlayer player = AudioPlayer();

  Duration position = Duration.zero;
  Duration duration = Duration.zero;

  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    initPlayer();
  }

  Future<void> initPlayer() async {
    await player.setUrl(
      "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
    );

    player.setLoopMode(LoopMode.one);

    player.durationStream.listen((d) {
      if (d != null) {
        setState(() {
          duration = d;
        });
      }
    });

    player.positionStream.listen((p) {
      setState(() {
        position = p;
      });
    });
  }

  void togglePlay() {
    if (isPlaying) {
      player.pause();
    } else {
      player.play();
    }

    setState(() {
      isPlaying = !isPlaying;
    });
  }

  String formatTime(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');

    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.ambience["title"])),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE6F0FF), Color(0xFFD6E4FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.self_improvement,
                size: 120,
                color: Colors.blueGrey,
              ),

              const SizedBox(height: 40),

              Slider(
                min: 0,
                max: duration.inSeconds.toDouble(),
                value: position.inSeconds.toDouble().clamp(
                  0,
                  duration.inSeconds.toDouble(),
                ),
                onChanged: (value) {
                  player.seek(Duration(seconds: value.toInt()));
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(formatTime(position)),
                  Text(formatTime(duration)),
                ],
              ),

              const SizedBox(height: 30),

              IconButton(
                iconSize: 80,
                icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                onPressed: togglePlay,
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                child: const Text("End Session"),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("End Session?"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Cancel"),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ReflectionScreen(
                                  ambienceTitle: widget.ambience["title"],
                                ),
                              ),
                            );
                          },
                          child: const Text("End"),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
