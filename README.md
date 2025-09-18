# Flutter Demo App

This project is a small Flutter application built as part of a coding task. It demonstrates Flutter UI implementation, navigation, and clean code practices based on the provided designs.

---

##  Features
- *Login Screen*
    - Simple login form with validation.
    - Navigation to Home on login button press.

- *Home Screen*
    - Displays user interface as per design.
    - Includes a *Manual Check-in* button to open a popup dialog.

- *Popup Dialog*
    - Triggered from the Home screen.
    - Designed to match the provided UI.

---

##  Tech Stack
- *Flutter*: 3.32.1
- *State Management*: [GetX](https://pub.dev/packages/get)
- *Navigation*: Named routes with GetX
- *Styling*: Custom themes and constants for colors, spacing, and text styles.
- *Animations & Transitions*: Light animations and smooth page transitions implemented.

---

##  Navigation Flow
1. *Login → Home*
    - On tapping the login button, the app navigates to the Home screen.
2. *Home → Popup*
    - Tapping the "Manual Check-in" button opens a popup dialog for Check-in.
    - Tapping the "Arrow down" button opens a popup dialog for Check-out.

---

##  Installation
1. Clone the repository: git clone https://github.com/AKSHAYZAPZ/check_in_task.git
2. Get dependencies: flutter pub get
3. Run the app: flutter run