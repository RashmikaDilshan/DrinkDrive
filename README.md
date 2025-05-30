# DriveMate

## Overview
This is a ride-hailing mobile application built using Flutter, designed to connect passengers needing rides with drivers offering services. The app features a modern, dark-themed interface that ensures a seamless cross-platform experience for  Android users. It supports user registration, login (including social login options), ride booking for passengers, and job management for drivers.

## Features
- **User Authentication**: Login and registration with email/password and social login options (Google, Facebook, Apple).
- **Passenger Features**: Book rides by specifying pickup and destination details, with real-time feedback via snackbars.
- **Driver Features**: View and manage available jobs, accept or reject rides, and access job history.
- **Responsive Design**: Custom widgets ensure a consistent UI across different screen sizes, with dynamic layouts and animations.
- **Theming**: Sleek black-and-white theme for a professional and cohesive look.

## Project Structure
The app follows a modular and maintainable structure, with key directories:
- **`mob/lib/main.dart`**: Entry point, initializes the app, sets up named routes, and defines the theme using `MaterialApp`.
- **`mob/lib/screens/`**: Contains all screen files:
  - `first_page.dart`: Landing page with logo and "Login"/"Register" buttons.
  - `login_page.dart`: Login screen with form and social login options.
  - `register_page.dart`: Registration screen for user details and role selection.
  - `driver_dashboard.dart`: Driver interface for managing jobs.
  - `reservation_booking.dart`: Passenger interface for booking rides.
  - `completed_jobs_page.dart`: Displays driver job history.
- **`mob/lib/widgets/`**: Reusable custom widgets:
  - `cbtn.dart`: `CtmButton` for responsive buttons.
  - `ctxt.dart`: `CtmText` for consistent text styling.
  - `login_form.dart`: Form for login input fields.
  - `text_input_form.dart`: Form for registration input fields.
- **`mob/lib/assets/`**: Stores images like `topicLogo.png` and `googleLogo.png`.
- **`mob/pubspec.yaml`**: Lists dependencies (e.g., Flutter,...) and assets.

## Installation
1. **Prerequisites**:
   - Flutter SDK (version 3.x or later)
   - Dart (compatible with Flutter version)
   - IDE (e.g., VS Code, Android Studio) with Flutter plugins

2. **Setup**:
   ```bash
   # Clone the repository
   git clone <repository-url>
   cd ride-hailing-app

   # Install dependencies
   flutter pub get

   # Run the app
   flutter run
   ```

3. **Configuration**:
   - Ensure `mob/pubspec.yaml` includes all required dependencies and assets.
   - Set up backend API endpoints for authentication and ride management (not covered in this frontend codebase).

## Usage
- **Passengers**:
  - Open the app and land on `FirstPage`.
  - Register or log in to access ride booking.
  - Use `reservation_booking.dart` to enter pickup/destination details and reserve a driver.
- **Drivers**:
  - After logging in as a driver, access `driver_dashboard.dart`.
  - View available jobs, accept/reject them, and check job history via `completed_jobs_page.dart`.

## Dependencies
- `flutter`: Core framework for building the app.
- `cupertino_icons`: For iOS-style icons.
- Additional dependencies (e.g., for HTTP requests or state management) may be required based on backend integration.

## Assets
- `topicLogo.png`: App logo displayed on the landing page and app bar.
- `googleLogo.png`, etc.: Icons for social login buttons.
- Located in `mob/lib/assets/`.

## Design Notes
- **Theming**: Consistent black background with white text, defined in `mob/lib/constants/colors.dart`.
- **Widgets**: Custom widgets (`CtmButton`, `CtmText`, etc.) ensure reusability and maintainability.
- **Validation**: Local input validation (e.g., email format, password length) before backend submission.
- **Responsiveness**: Widgets like `CtmButton` adapt to screen sizes, and job cards wrap to prevent overflow.

## Contributing
1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/YourFeature`).
3. Commit changes (`git commit -m 'Add YourFeature'`).
4. Push to the branch (`git push origin feature/YourFeature`).
5. Open a pull request.

## License
This project is licensed under the MIT License.
