# login_architecture_app

A new Flutter project.


# 🌿 Flutter Login App

## About

This is a simple login app built using Flutter.
The focus of this project is mainly on how the code is structured rather than how fancy the UI looks.

I’ve used clean architecture principles and BLoC for state management to keep things organized and scalable.

---

## Features

* Login screen with username and password
* Shows loading state while logging in
* Handles success and error properly
* Redirects to home screen after login
* Logout button to return back to login
* Nature-themed UI using green colors 

---

## How the App is Structured

The project is divided into layers so that each part has a clear responsibility:

* **UI (Presentation)** → Only handles what the user sees
* **BLoC** → Manages states like loading, success, failure
* **Repository** → Connects BLoC with data source
* **Data Source** → Handles data fetching
* **Network Layer** → Simulates API call

This way, the UI doesn’t directly depend on API or logic.

---

## State Management

I used `flutter_bloc` for handling state.

Events:

* LoginRequested

States:

* Initial
* Loading
* Success
* Failure

---

## Dependency Injection

All dependencies are injected using `get_it`.

Nothing is created directly inside classes, which makes the code cleaner and easier to maintain.

---

## Project Structure

lib/

* main.dart
* injection.dart
* features/login/

  * presentation/
  * bloc/
  * repository/
  * data_source/
  * network/

---

## How to Run

Just run:

```
flutter pub get
flutter run
```

---

## Test Credentials

Username: admin
Password: 1234

---

## Flow

* Enter username and password
* Click login
* Shows loading
* If correct → goes to home screen
* Click logout → goes back to login screen

---

## Notes

This project is mainly focused on architecture and clean code.
UI is kept simple but styled with a nature theme.

If I had more time, I would add:

* Proper form validation
* Unit tests for BLoC
* Real API integration

---

## Author

Created as part of a Flutter architecture assignment.
