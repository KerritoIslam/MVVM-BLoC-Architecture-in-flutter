# Exercise 8: API-Connected App

## Part 4 - Module 8: BLoC with API and Repository Pattern

### Goal
Create a simple app that fetches data from an API, displaying loading state, results, and errors.

### Builds On
Directly extends the User List with Retry practice from Module 7, replacing simulated data with a real API call.

### Requirements
1. Create an `ApiClient` class responsible for calling a real or public sample API and parsing the response.
2. Create a `Repository` class that wraps the ApiClient and exposes a simple method like getItems().
3. Update the Bloc from Module 7 to call the Repository (instead of simulated data) inside an async event handler, wrapped in try/catch.
4. Confirm the UI correctly shows Loading, then either the fetched Success data or an Error state with retry.

### Hint
Keep the Bloc's handler thin: it should orchestrate emit() calls, while the ApiClient/Repository do the actual data work.

### Concepts Covered
- Separating data sources
- Repository pattern
- Connecting BLoC with APIs
- Handling asynchronous operations
- Error handling
