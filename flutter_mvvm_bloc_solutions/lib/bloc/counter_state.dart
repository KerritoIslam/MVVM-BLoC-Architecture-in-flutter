

class CounterState  {
   final int count;
   const CounterState({this.count = 0});

}

class CounterInitial extends CounterState {
  const CounterInitial() : super(count: 0);
}

class CounterLoaded extends CounterState {
  const CounterLoaded(int count) : super(count: count);
}

class CounterError extends CounterState {
  final String message;

  const CounterError(this.message) : super(count: 0);
}
class CounterLoading extends CounterState {
  const CounterLoading(int count) : super(count: count);
}