import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:tuko/models/lessons.dart';

class Numberlessons extends StatefulWidget {
  const Numberlessons({super.key, required this.number});

  final Lessons number;

  @override
  State<Numberlessons> createState() => _NumbersLessonsState();
}

class _NumbersLessonsState extends State<Numberlessons> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.orange,
      child: Row(
        children: [
          Container(
            color: Colors.white60,
            child: Image.asset(widget.number.image),
          ),
          SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 14),
              Text(widget.number.jpname, style: TextStyle(color: Colors.white)),
              Text(widget.number.enname, style: TextStyle(color: Colors.white)),
            ],
          ),
          Spacer(flex: 1),
          IconButton(
            onPressed: () {
              final player = AudioPlayer();
              player.play(AssetSource(widget.number.sound));
            },
            icon: Icon(Icons.arrow_right, size: 40, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
