# Midterm: Campus Companion Student Hub

DCIT 26 Midterm Practical Exam — Cavite State University

**Group name:** AusFitious

**GitHub repository:** https://github.com/Isaging/campus_companion_student_hub.git

## Member roster

| Member | Name | Student number | Role |
|---|---|---|---|
| 1 | Alvarez, Joyce | 202402770 | Main screen & structure |
| 2 | Ronario, Johann Carl | 202402963 | Profile and Quick List |
| 3 | Metillo, Mike Angelo A. | 202405033 | About dialog, assets & docs |

## Individual contribution map

### Joyce — Main screen & structure (`main.dart`, `student_hub_screen.dart`)

- `MaterialApp`, `Scaffold`, `AppBar` with the title "Campus Companion"
- Greeting text and the visible "Hello World!"
- `SingleChildScrollView` wrapping the whole screen so nothing overflows
- Puts Member 2's and Member 3's widgets together on the screen
- Owns the About button that opens Member 3's dialog

### Johanne — Profile and Quick List (`student_profile_section.dart`, `quick_list_section.dart`)

- Student Profile with all six fields: Name, Age, Course/Year/Section, About me, Achievements, Skills
- Text field with the "Enter Item" hint and an ADD button
- `StatefulWidget` with a `List<String>`, `setState`, `trim()` check to reject empty or whitespace input, and `controller.clear()` after adding
- List shown with `ListView.builder` (`shrinkWrap: true`, `NeverScrollableScrollPhysics`) so it works inside Member 1's scroll view

### Angelo — About dialog, assets & docs (`companion_info_dialog.dart`, `assets/`, `README.md`)

- Separate reusable dialog widget: centered image, long scrollable text, Close button at the bottom
- Images from `assets/` (`ilovecvsu.jpg` for the dialog, `pusa.jpg` for the profile avatar), declared in `pubspec.yaml` — no network dependency
- README with group name, roster, per-member files, and run instructions
- Builds the final ZIP: `DCIT26_MIDTERM_CAMPUS_COMPANION_<GROUPNAME>.zip`

## Project structure

```
campus_companion_student_hub/
├── lib/
│   ├── main.dart                    (Joyce)
│   ├── student_hub_screen.dart      (Joyce)
│   ├── student_profile_section.dart (Johanne)
│   ├── quick_list_section.dart      (Johanne)
│   └── companion_info_dialog.dart   (Angelo)
├── assets/
│   ├── ilovecvsu.jpg                (Angelo) — About dialog image
│   └── pusa.jpg                     (Angelo) — profile avatar
├── android/
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Project setup and run instructions

1. Install Flutter (stable channel) and Android Studio with an Android emulator or a connected device.
2. Clone the repository: `git clone https://github.com/Isaging/campus_companion_student_hub.git`
3. Open the project folder, then run `flutter pub get` to download dependencies.
4. Start an emulator or connect a device, then run `flutter run`.
5. Optional check: `flutter analyze` should report no issues.
6. Tap **About Campus Companion** on the main screen to open Member 3's dialog.

## Submission ZIP

`DCIT26_MIDTERM_CAMPUS_COMPANION_AusFitious.zip`

Includes `lib/`, `assets/`, `pubspec.yaml`, `pubspec.lock`, and `README.md`.
Excludes `build/` and `.dart_tool/`.

Rebuild from the project folder after any file changes:

```powershell
Compress-Archive -Path lib,pubspec.yaml,pubspec.lock,assets,README.md `
  -DestinationPath DCIT26_MIDTERM_CAMPUS_COMPANION_AusFitious.zip -Force
```
