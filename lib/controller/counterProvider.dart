import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Counterprovider extends ChangeNotifier {
  int count = 0;
  void increasment() {
    count++;
    notifyListeners();
  }

  void decreasment() {
    count--;
    notifyListeners();
  }
}
