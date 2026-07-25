# Exercise 1: Analyze and Refactor a Small App

## Part 1 - Module 1: Introduction to Software Architecture

### Goal
Analyze a simple Flutter app and identify its UI code, business logic, and data handling, then refactor it to separate those responsibilities.

### Requirements
1. Take (or write) a small single-file Flutter screen that fetches data, validates something, and displays it, all inside one widget.
2. Annotate or list which lines are UI code, which are business logic, and which are data handling.
3. Extract the business logic into a plain Dart class with no Flutter imports.
4. Extract the data handling into its own class (e.g. a simple data source class).
5. Confirm the widget now only builds UI and delegates logic/data calls to the extracted classes.

### Hint
The test for a good split: could you test the business logic class without ever creating a widget?

### Concepts Covered
- What is software architecture?
- Why architecture matters in Flutter
- Problems with putting all code inside widgets
- Separation of concerns
- Benefits of clean and maintainable code
