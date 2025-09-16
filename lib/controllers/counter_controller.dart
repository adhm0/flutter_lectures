import 'package:flutter/material.dart';

class CounterController extends ChangeNotifier {
  int counter = 10;

  void increment() {
    counter++;
    notifyListeners();
  }

  void decrement() {
    counter--;
    notifyListeners();
  }
}
