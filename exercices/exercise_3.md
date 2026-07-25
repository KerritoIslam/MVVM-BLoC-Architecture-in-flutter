# Exercise 3: Convert to MVVM Structure

## Part 2 - Module 3: Creating an MVVM Project Structure

### Goal
Convert an existing Flutter app into an MVVM folder structure.

### Builds On
Restructures the MVVM Counter App from Module 2 into proper folders.

### Requirements
1. Create `models/`, `views/`, `viewmodels/`, and `services/` folders under lib/.
2. Move the CounterModel into `models/`, CounterViewModel into `viewmodels/`, and CounterView into `views/`.
3. If any data would come from an external source, create a placeholder service/repository class in `services/`.
4. Update imports across the project and confirm the app still runs identically after the reorganization.

### Hint
The reorganization shouldn't change behavior at all - it's purely about where code lives and how it's grouped.

### Concepts Covered
- Organizing Flutter projects
- Models, Views, ViewModels, Services folders
- Separating UI from logic
- Managing dependencies between layers
