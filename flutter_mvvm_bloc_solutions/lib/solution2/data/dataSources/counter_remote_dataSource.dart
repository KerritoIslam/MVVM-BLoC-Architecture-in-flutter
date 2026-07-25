import 'package:flutter_mvvm_bloc/solution2/data/models/counter_model.dart';

class CounterRemoteDataSource {
  Future<CounterModel> fetchCount() async {
    await Future.delayed(const Duration(seconds: 1));
    return CounterModel(count: 0);
  }
  
}