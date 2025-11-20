import 'package:flutter/material.dart';

class Providerbas extends ChangeNotifier {
  int counter = 0;
  int counter2 = 0;
  void AddPointProvider(String teamName, int vlue) {
    if (teamName == "Team A") {
      counter += vlue;
    }
    if (teamName == "Team B") {
      counter2 += vlue;
    }
    notifyListeners();
  }

  void reset() {
    counter = 0;
    counter2 = 0;
    notifyListeners();
  }
}
