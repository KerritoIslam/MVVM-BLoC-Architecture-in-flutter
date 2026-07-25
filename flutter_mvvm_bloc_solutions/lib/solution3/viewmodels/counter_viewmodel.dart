import 'package:flutter/material.dart';
import '../models/counter_model.dart';

class CounterViewModel extends ChangeNotifier {
  final CounterModel _model = CounterModel();

  int get count => _model.count;

  void increment() {
    _model.count++;
    notifyListeners();
  }

  void decrement() {
    _model.count--;
    notifyListeners();
  }

  void reset() {
    _model.count = 0;
    notifyListeners();
  }
}
