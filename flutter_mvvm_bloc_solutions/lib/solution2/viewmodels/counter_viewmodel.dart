import 'package:flutter/material.dart';
import 'package:flutter_mvvm_bloc/solution2/data/dataSources/counter_remote_dataSource.dart';
import '../data/models/counter_model.dart';

class CounterViewModel extends ChangeNotifier {
  final CounterRemoteDataSource _remoteDataSource = CounterRemoteDataSource();
  late CounterModel _model;
  bool _isLoaded = false;
  
  int get count => _isLoaded ? _model.count : 0;

  Future<void> fetchCount() async {
    _model = await _remoteDataSource.fetchCount();
    _isLoaded = true;
    notifyListeners();
  }

  void increment() {
    if (!_isLoaded) return;
    _model.count++;
    notifyListeners();
  }

  void decrement() {
    if (!_isLoaded) return;
    _model.count--;
    notifyListeners();
  }

  void reset() {
    if (!_isLoaded) return;
    _model.count = 0;
    notifyListeners();
  }
}
