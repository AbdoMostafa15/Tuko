import 'package:flutter/material.dart';
import 'package:tuko/models/lessons.dart';
import 'package:tuko/widgets/phraseslessons.dart';

class PhrasesPage extends StatelessWidget {
  const PhrasesPage({super.key});
  final List<Lessons> phrases = const [
    Lessons(
      image: "",
      jpname: "Kimasu ka",
      enname: "Are You Coming",
      sound: "sounds/phrases/are_you_coming.wav",
    ),
    Lessons(
      image: "",
      jpname: "Kōdoku o o wasurenaku",
      enname: "Dont Forget To Subscribe",
      sound: "sounds/phrases/dont_forget_to_subscribe.wav",
    ),
    Lessons(
      image: "",
      jpname: "Go kibun wa ikagadesu ka",
      enname: "How Are You Feeling",
      sound: "sounds/phrases/how_are_you_feeling.wav",
    ),
    Lessons(
      image: "",
      jpname: "Watashi wa anime ga daisukidesu",
      enname: "I Love Anime",
      sound: "sounds/phrases/i_love_anime.wav",
    ),
    Lessons(
      image: "",
      jpname: "Watashi wa puroguramingu ga daisukidesu",
      enname: "I Love Programming",
      sound: "sounds/phrases/i_love_programming.wav",
    ),
    Lessons(
      image: "",
      jpname: "Puroguramingu wa kantandesu",
      enname: "Programming Is Easy",
      sound: "sounds/phrases/programming_is_easy.wav",
    ),
    Lessons(
      image: "",
      jpname: "Kimasu ka",
      enname: "Are You Coming",
      sound: "sounds/phrases/are_you_coming.wav",
    ),
    Lessons(
      image: "",
      jpname: "Anata no namae wa nandesuka",
      enname: "What Is Your Name",
      sound: "sounds/phrases/what_is_your_name.wav",
    ),
    Lessons(
      image: "",
      jpname: "Doko ni iku no",
      enname: "Where Are You Going",
      sound: "sounds/phrases/where_are_you_going.wav",
    ),
    Lessons(
      image: "",
      jpname: "Hai, ikimasuv",
      enname: "Yes Im Coming",
      sound: "sounds/phrases/yes_im_coming.wav",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Colors.brown[900],
        title: Text("Phrases", style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        itemCount: phrases.length,
        itemBuilder: (context, index) {
          return Phraseslessons(phrases: phrases[index]);
        },
      ),
    );
  }
}
