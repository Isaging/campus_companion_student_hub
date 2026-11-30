# Midterm: Campus Companion Student Hub

DCIT 26 Midterm Practical Exam — Cavite State University

**Group name:** AusFitious

**GitHub repository:** https://github.com/Isaging/campus_companion_student_hub.git

## Member roster

| Member | Name | Student number | Role |
|---|---|---|---|
| Member 1 | Alvarez, Joyce | `<student number>` | `main.dart`, `student_hub_screen.dart` — main screen, scrolling, integration, "About Campus Companion" button |
| Member 2 | Metillo, Mike Angelo A. | `<student number>` | `student_profile_section.dart`, `quick_list_section.dart` — profile fields, Enter Item input, ADD button, list |
| Member 3 | Ronario, Johann Carl | `<student number>` | `companion_info_dialog.dart`, `assets/`, `pubspec.yaml` (assets entry), `README.md`, final ZIP |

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
│   └── campus_companion.png         (Angelo)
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

Include `lib/`, `pubspec.yaml`, `pubspec.lock`, `assets/`, `README.md`.
Exclude `build/` and `.dart_tool/`.

Rebuild from the project folder after any file changes:

```powershell
Compress-Archive -Path lib,assets,android,ios,web,windows,linux,macos,test,pubspec.yaml,pubspec.lock,analysis_options.yaml,README.md `
  -DestinationPath DCIT26_MIDTERM_CAMPUS_COMPANION_AusFitious.zip -Force
```
