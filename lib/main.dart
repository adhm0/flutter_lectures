import 'package:flutter/material.dart';
import 'package:flutter_lectures/controllers/app_controller.dart';
import 'package:flutter_lectures/controllers/counter_controller.dart';
import 'package:flutter_lectures/pages/app.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppController()..getData()),
        ChangeNotifierProvider(create: (context) => CounterController()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: App()),
    );
  }
}
