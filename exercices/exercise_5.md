# Exercise 5: BLoC Counter

## Part 3 - Module 5: Introduction to BLoC

### Goal
Create a simple counter using BLoC.

### Builds On
Reworks the MVVM Counter App concept from Part 1 into the BLoC pattern for comparison.

### Requirements
1. Add the `flutter_bloc` package to the project.
2. Define CounterEvent types: Increment and Decrement.
3. Define a CounterState holding the current count.
4. Create a CounterBloc that maps each event to a new emitted state.
5. Build a UI that dispatches events via `bloc.add()` and displays the current state via `BlocBuilder`.

### Hint
Compare this BLoC counter to your Module 2 MVVM counter - notice how logic is now expressed as explicit events and states rather than direct method calls.

### Concepts Covered
- What is BLoC?
- Why use BLoC?
- setState vs Provider vs BLoC
- Reactive programming
- BLoC architecture overview
