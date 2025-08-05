import 'package:flutter/material.dart';
import 'package:tuko/models/lessons.dart';
import 'package:tuko/widgets/colorslessons.dart';

class Colorspage extends StatelessWidget {
  const Colorspage({super.key});
  final List<Lessons> colors = const [
    Lessons(
      image: "assets/images/colors/color_black.png",
      jpname: "Kuro",
      enname: "Black",
      sound: "sounds/colors/black.wav",
    ),
    Lessons(
      image: "assets/images/colors/color_brown.png",
      jpname: "Chairo",
      enname: "Brown",
      sound: "sounds/colors/brown.wav",
    ),
    Lessons(
      image: "assets/images/colors/color_dusty_yellow.png",
      jpname: "Hokori ppoi kiiro",
      enname: "Dusty Yellow",
      sound: "sounds/colors/dusty yellow.wav",
    ),
    Lessons(
      image: "assets/images/colors/color_gray.png",
      jpname: "Gurē",
      enname: "Gray",
      sound: "sounds/colors/gray.wav",
    ),
    Lessons(
      image: "assets/images/colors/color_green.png",
      jpname: "Midori",
      enname: "Green",
      sound: "sounds/colors/green.wav",
    ),
    Lessons(
      image: "assets/images/colors/color_red.png",
      jpname: "Aka",
      enname: "Red",
      sound: "sounds/colors/red.wav",
    ),
    Lessons(
      image: "assets/images/colors/color_white.png",
      jpname: "Shiro",
      enname: "White",
      sound: "sounds/colors/white.wav",
    ),
    Lessons(
      image: "assets/images/colors/yellow.png",
      jpname: "Kiiro",
      enname: "Yellow",
      sound: "sounds/colors/yellow.wav",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Colors.brown[900],
        title: Text("Colors", style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) {
          return Colorslessons(colors: colors[index]);
        },
      ),
    );
  }
}
