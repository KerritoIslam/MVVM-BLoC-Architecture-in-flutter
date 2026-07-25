# Exercise 7: User List with Retry

## Part 4 - Module 7: Managing Complex States with BLoC

### Goal
Create a user list screen with loading state, displaying users, error handling, and a retry action.

### Builds On
Extends the BLoC Login Flow patterns from Module 6.

### Requirements
1. Define UsersEvent (e.g. FetchUsers, RetryFetchUsers) and UsersState (Loading, Loaded, Error) as immutable, Equatable-based classes.
2. Create a UsersBloc that emits Loading then either Loaded(users) or Error(message) when handling FetchUsers.
3. Build the UI with `BlocBuilder`: show a spinner on Loading, a ListView of users on Loaded, and an error message with a Retry button on Error.
4. Wire the Retry button to dispatch the fetch event again.

### Hint
Simulate an occasional failure (e.g. randomly or via a toggle) so you can exercise both the Loaded and Error/Retry paths.

### Concepts Covered
- Designing states properly
- Loading, Success, Error states
- Immutable states
- Using Equatable
- Avoiding unnecessary rebuilds
