# Exercise 2: MVVM Counter App

## Part 1 - Module 2: Understanding MVVM Architecture

### Goal
Create a simple counter app following MVVM: View displays UI, ViewModel manages counter logic, Model stores data.

### Builds On
Builds on the layer-separation exercise from Module 1.

### Requirements
1. Create a `CounterModel` class holding an int count.
2. Create a `CounterViewModel` class that holds a CounterModel instance, exposes a count getter, and exposes increment()/decrement() methods.
3. Create a `CounterView` widget that only displays the current count and calls viewModel.increment()/decrement() on button presses.
4. Confirm the View contains no logic beyond reading values and calling ViewModel methods.

### Hint
Even without Provider yet, you can pass the ViewModel instance directly into the View's constructor to see the pattern work.

### Concepts Covered
- What is MVVM?
- Model, View, ViewModel roles
- Communication flow between layers
- Responsibilities of each component
- MVVM in Flutter with ChangeNotifier
