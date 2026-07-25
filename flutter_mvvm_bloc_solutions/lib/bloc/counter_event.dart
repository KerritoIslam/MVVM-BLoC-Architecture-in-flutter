abstract class CounterEvent {}

class Increment extends CounterEvent {
  final int step;
  Increment({this.step = 1});
}

class Decrement extends CounterEvent {
  final int step;
  Decrement({this.step = 1});
}

class ResetCounter extends CounterEvent {}
