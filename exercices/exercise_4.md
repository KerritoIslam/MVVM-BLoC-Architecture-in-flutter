# Exercise 4: MVVM Login Form

## Part 2 - Module 4: State Management in MVVM

### Goal
Create a login form where View handles UI, ViewModel handles validation and login logic, and Model represents user data.

### Builds On
Reuses the MVVM folder structure from Module 3.

### Requirements
1. Create a `User` model with fields like email and name.
2. Create a `LoginViewModel` (extending ChangeNotifier) exposing email/password fields, a validate() method, and a login() method that sets a loading flag and (without a real backend) simulates success.
3. Wire LoginViewModel above LoginView using `ChangeNotifierProvider`.
4. Build LoginView with TextFields bound to the ViewModel's values and a Login button calling viewModel.login().
5. Confirm the View shows validation errors and a loading indicator purely by reading from the ViewModel, with no logic living in the View itself.

### Hint
Use `context.watch<LoginViewModel>()` inside build() to rebuild the View whenever the ViewModel calls notifyListeners().

### Concepts Covered
- Application state
- Local state vs shared state
- Why setState() is not enough
- ChangeNotifier
- Using Provider with MVVM
