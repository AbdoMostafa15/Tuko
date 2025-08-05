import 'package:flutter/material.dart';
import 'package:tuko/models/lessons.dart';
import 'package:tuko/widgets/familylessons.dart';

class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});

  @override
  State<FamilyPage> createState() => _FamilypageState();
}

class _FamilypageState extends State<FamilyPage> {
  final List<Lessons> lessons = const [
    Lessons(
      image: "assets/images/family_members/family_father.png",
      jpname: "Chichioya",
      enname: "Father",
      sound: "sounds/family_members/father.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_daughter.png",
      jpname: "Musume",
      enname: "daughter",
      sound: "sounds/family_members/daughter.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_son.png",
      jpname: "Musuko",
      enname: "son",
      sound: "sounds/family_members/son.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_grandfather.png",
      jpname: "Ojīsan",
      enname: "grand Father",
      sound: "sounds/family_members/grandfather.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_grandmother.png",
      jpname: "Sobo",
      enname: "grand mother",
      sound: "sounds/family_members/grandmother.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_mother.png",
      jpname: "Hahaoya",
      enname: "mother",
      sound: "sounds/family_members/mother.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_older_brother.png",
      jpname: "Ni-San",
      enname: "older brother",
      sound: "sounds/family_members/olderbother.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_older_sister.png",
      jpname: "Ane",
      enname: "older sister",
      sound: "sounds/family_members/oldersister.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_younger_brother.png",
      jpname: "Otōto",
      enname: "younger brother",
      sound: "sounds/family_members/youngerbrohter.wav",
    ),
    Lessons(
      image: "assets/images/family_members/family_younger_sister.png",
      jpname: "Imōto",
      enname: "younger sister",
      sound: "sounds/family_members/youngersister.wav",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Colors.brown[900],
        title: Text("Family Members", style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          return Familylessons(family: lessons[index]);
        },
      ),
    );
  }
}
