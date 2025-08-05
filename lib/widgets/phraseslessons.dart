import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:tuko/models/lessons.dart';

class Phraseslessons extends StatefulWidget {
  const Phraseslessons({super.key, required this.phrases});

  final Lessons phrases;

  @override
  State<Phraseslessons> createState() => _PhraseslessonsState();
}

class _PhraseslessonsState extends State<Phraseslessons> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: double.infinity,
      color: Colors.blueAccent,
      child: Row(
        children: [
          SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.phrases.jpname,
                style: TextStyle(color: Colors.white),
              ),
              Text(
                widget.phrases.enname,
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
          Spacer(flex: 1),
          IconButton(
            onPressed: () {
              final player = AudioPlayer();
              player.play(AssetSource(widget.phrases.sound));
            },
            icon: Icon(Icons.arrow_right, size: 40, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
