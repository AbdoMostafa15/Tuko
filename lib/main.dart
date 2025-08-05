import 'package:flutter/material.dart';
import 'package:tuko/home.dart';

void main() async {
  runApp(const Tuko());
}

class Tuko extends StatelessWidget {
  const Tuko({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}
