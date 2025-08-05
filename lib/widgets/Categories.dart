import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Categories extends StatelessWidget {
  Categories({super.key, this.text, this.color});
  String? text;
  Color? color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: double.infinity,
      color: color,
      child: Padding(
        padding: const EdgeInsets.only(top: 18, left: 13),
        child: Text(
          textAlign: TextAlign.start,
          "$text",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
