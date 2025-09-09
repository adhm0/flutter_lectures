// Lecture 5 : List View + ListView Builder
import 'package:flutter/material.dart';
import 'package:flutter_lectures/pages/app.dart';
import 'package:flutter_lectures/pages/error_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: App());
  }
}
