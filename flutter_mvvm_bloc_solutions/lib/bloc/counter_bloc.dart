import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState()) {
    
    on<Increment>((event, emit) {
      emit(CounterState(count: state.count + event.step));
    });
    on<Decrement>((event, emit) async{
      emit(CounterLoading(state.count));
      await Future.delayed(const Duration(seconds: 3));
      emit(CounterState(count: state.count - event.step));
    });
    on<ResetCounter>((event, emit) {
      emit(const CounterState(count: 0));
    });
  }
}
