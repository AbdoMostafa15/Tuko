import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:tuko/models/lessons.dart';

class Colorslessons extends StatefulWidget {
  const Colorslessons({super.key, required this.colors});
  final Lessons colors;

  @override
  State<Colorslessons> createState() => _ColorslessonsState();
}

class _ColorslessonsState extends State<Colorslessons> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 88,
      width: double.infinity,
      color: Colors.teal,
      child: Row(
        children: [
          Image.asset(widget.colors.image),
          SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.colors.jpname, style: TextStyle(color: Colors.white)),
              Text(widget.colors.enname, style: TextStyle(color: Colors.white)),
            ],
          ),
          Spacer(flex: 1),
          IconButton(
            onPressed: () {
              final player = AudioPlayer();
              player.play(AssetSource(widget.colors.sound));
            },
            icon: Icon(Icons.arrow_right, size: 40, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
