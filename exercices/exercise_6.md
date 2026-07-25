# Exercise 6: BLoC Login Flow

## Part 3 - Module 6: Core BLoC Concepts

### Goal
Build a login flow using BLoC with Login event, Loading state, Success state, and Error state.

### Builds On
Extends the BLoC Counter setup from Module 5's package/project structure.

### Requirements
1. Define LoginEvent (with a LoginSubmitted event carrying email/password) and LoginState (Initial, Loading, Success, Error) classes.
2. Create a LoginBloc that, on LoginSubmitted, emits Loading, then simulates a login (no backend) and emits either Success or Error.
3. Wrap the login screen with `BlocProvider<LoginBloc>`.
4. Use `BlocConsumer` to both rebuild the form (showing a spinner during Loading) and show a Snackbar/navigate on Error/Success respectively.

### Hint
Keep validation (empty fields, email format) inside the Bloc's handler before emitting Loading, so invalid input can emit Error immediately without a fake delay.

### Concepts Covered
- Events
- States
- BLoC class
- Event -> Logic -> State flow
- BlocProvider
- BlocBuilder
- BlocListener
- BlocConsumer
