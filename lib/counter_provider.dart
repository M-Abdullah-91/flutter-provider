import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  int counter = 0;

  void incrementCounter() {
    counter++;
    notifyListeners();
  }

  void decrementCounter() {
    counter--;
    notifyListeners();
  }
}

class NameProvider extends ChangeNotifier {
  String? name = "Abdullah";

  void updateName(String? newName) {
    name = newName;
    notifyListeners();
  }
}
