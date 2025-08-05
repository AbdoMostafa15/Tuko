import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:tuko/models/lessons.dart';

class Familylessons extends StatefulWidget {
  const Familylessons({super.key, required this.family});

  final Lessons family;

  @override
  State<Familylessons> createState() => _FamilylessonsState();
}

class _FamilylessonsState extends State<Familylessons> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: double.infinity,
      color: Colors.green,
      child: Row(
        children: [
          Container(
            color: Colors.amber[50],
            child: Image.asset(widget.family.image),
          ),
          SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.family.jpname, style: TextStyle(color: Colors.white)),
              Text(widget.family.enname, style: TextStyle(color: Colors.white)),
            ],
          ),
          Spacer(flex: 1),
          IconButton(
            onPressed: () {
              final player = AudioPlayer();
              player.play(AssetSource(widget.family.sound));
            },
            icon: Icon(Icons.arrow_right, size: 40, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
