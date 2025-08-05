import 'package:flutter/material.dart';
import 'package:tuko/screens/colorspage.dart';
import 'package:tuko/screens/family_page.dart';
import 'package:tuko/screens/numbers_page.dart';
import 'package:tuko/screens/phrases_page.dart';
import 'package:tuko/widgets/Categories.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[50],
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Colors.brown[900],
        title: Text("Tuko", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Numberspage()),
              );
            },
            child: Categories(text: "Numbers", color: Colors.orange),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FamilyPage()),
              );
            },
            child: Categories(text: "Family Members", color: Colors.green),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Colorspage()),
              );
            },
            child: Categories(text: "Colors", color: Colors.deepPurpleAccent),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PhrasesPage()),
              );
            },
            child: Categories(text: "Phrases", color: Colors.lightBlueAccent),
          ),
        ],
      ),
    );
  }
}
