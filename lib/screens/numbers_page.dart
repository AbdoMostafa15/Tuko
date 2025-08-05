import 'package:flutter/material.dart';
import 'package:tuko/models/lessons.dart';
import 'package:tuko/widgets/numberlessons.dart';

class Numberspage extends StatefulWidget {
  const Numberspage({super.key});
  @override
  State<Numberspage> createState() => _NumberspageState();
}

class _NumberspageState extends State<Numberspage> {
  final List<Lessons> numbers = const [
    Lessons(
      sound: "sounds/numbers/number_one_sound.mp3",
      image: "assets/images/numbers/number_one.png",
      jpname: "ichi",
      enname: "one",
    ),
    Lessons(
      sound: "sounds/numbers/number_two_sound.mp3",
      image: "assets/images/numbers/number_two.png",
      jpname: "ni",
      enname: "two",
    ),
    Lessons(
      sound: "sounds/numbers/number_three_sound.mp3",
      image: "assets/images/numbers/number_three.png",
      jpname: "san",
      enname: "three",
    ),
    Lessons(
      sound: "sounds/numbers/number_four_sound.mp3",
      image: "assets/images/numbers/number_four.png",
      jpname: "shi",
      enname: "four",
    ),
    Lessons(
      sound: "sounds/numbers/number_five_sound.mp3",
      image: "assets/images/numbers/number_five.png",
      jpname: "go",
      enname: "five",
    ),
    Lessons(
      sound: "sounds/numbers/number_six_sound.mp3",
      image: "assets/images/numbers/number_six.png",
      jpname: "roku",
      enname: "six",
    ),
    Lessons(
      sound: "sounds/numbers/number_seven_sound.mp3",
      image: "assets/images/numbers/number_seven.png",
      jpname: "shichi",
      enname: "seven",
    ),
    Lessons(
      sound: "sounds/numbers/number_eight_sound.mp3",
      image: "assets/images/numbers/number_eight.png",
      jpname: "hachi",
      enname: "eight",
    ),
    Lessons(
      sound: "sounds/numbers/number_nine_sound.mp3",
      image: "assets/images/numbers/number_nine.png",
      jpname: "ku",
      enname: "nine",
    ),
    Lessons(
      sound: "sounds/numbers/number_ten_sound.mp3",
      image: "assets/images/numbers/number_ten.png",
      jpname: "juu",
      enname: "ten",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Colors.brown[900],
        title: Text("Numbers", style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return Numberlessons(number: numbers[index]);
        },
      ),
    );
  }
}
