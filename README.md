# Quiz #02
**Course:** Mobile Application Development  
**University:** Riphah International University

## Project Title
**ProfileApp**

## Description
This Flutter application demonstrates the use of basic Flutter widgets and layout structures. It showcases how to design a simple profile screen with text, images, buttons, containers, text fields, and orientation detection.

## Final Preview

![Profile Screen](assets/profileScreen1.png)
![Username Update](assets/profileScreen2.png)

## Features
- Scaffold with AppBar titled "Profile Screen"
- SafeArea to ensure UI fits within the visible screen area
- Column layout containing:
    - Profile picture (using `Image.asset` or an `Icon`)
    - User information displayed with `RichText`
    - Row containing two buttons (`ElevatedButton` and `TextButton`)
- Container with background color and padding to display a short description
- TextField for editing username with validation message if empty
- Dynamic username update in the profile section
- Display of current screen orientation using `MediaQuery`

## Learning Outcomes
Students will demonstrate understanding of:
- Flutter's basic widgets
- Layout composition (Column and Row)
- Event handling through buttons and text fields
- Image and text styling
- Orientation detection and responsive design concepts

## How to Run
1. Clone or download the project.
2. Open it in Android Studio or VS Code.
3. Ensure Flutter SDK is installed and configured.
4. Run the following commands in terminal:
   ```bash
   flutter pub get
   flutter run

## Folder Structure

```agsl
lib/
 └── main.dart
assets/
 └── profile.jpg
pubspec.yaml

```

## Author

- Jaffar Raza Kazmi
- Department of Computer Science
- Riphah International University