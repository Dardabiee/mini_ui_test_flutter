import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AlphabetClass {
  final String title;
  final String  time;
  final Color color;

  AlphabetClass({
    required this.title,
    required this.time,
    required this.color,
  });
}

List<AlphabetClass> listAlphabetClass =[
  AlphabetClass(title: "Fun phonic sounds\nFrom A-Z", time: "25:00", color: Colors.pink.shade100),
  AlphabetClass(title: "Learn alphabet with\nanimation", time: "20:00", color: Colors.blue.shade100),
  AlphabetClass(title: "How to write letter\nfrom A-Z", time: "27:00", color: Colors.yellow.shade100)
];