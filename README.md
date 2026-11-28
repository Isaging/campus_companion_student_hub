# Campus Companion: Student Hub

DCIT 26 Midterm Practical Exam — Cavite State University

**Group name:** AusFitious <!-- TODO: confirm the final group name used in the ZIP -->

## Members and assigned files

> TODO: fill in student numbers and confirm the member order below.

| Member | Name | Student number | Assigned feature / files |
|---|---|---|---|
| Member 1 | Alvarez, Joyce | `<student number>` | `main.dart`, `student_hub_screen.dart` — main screen, scrolling, integration, "About Campus Companion" button |
| Member 2 | Metillo, Mike Angelo A. | `<student number>` | `student_profile_section.dart`, `quick_list_section.dart` — profile fields, Enter Item input, ADD button, list |
| Member 3 | Ronario, Johann Carl | `<student number>` | `companion_info_dialog.dart`, `assets/`, `pubspec.yaml` (assets entry), `README.md`, final ZIP |

## Project structure

```
campus_companion_student_hub/
├── lib/
│   ├── main.dart                    (Member 1)
│   ├── student_hub_screen.dart      (Member 1)
│   ├── student_profile_section.dart (Member 2)
│   ├── quick_list_section.dart      (Member 2)
│   └── companion_info_dialog.dart   (Member 3)
├── assets/
│   └── campus_companion.png         (Member 3)
├── android/
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## How to run

1. Install Flutter (stable channel) and Android Studio / an Android emulator or device.
2. In the project folder, run `flutter pub get` to download dependencies.
3. Connect a device or start an emulator, then run `flutter run`.
4. Optional check: `flutter analyze` should report no issues.

## How to open the About dialog (for Member 1)

Import the widget and call:

```dart
showDialog(
  context: context,
  builder: (context) => const CompanionInfoDialog(),
);
```

## Submission ZIP

Name: `DCIT26_MIDTERM_CAMPUS_COMPANION_<GROUPNAME>.zip`
(for this group: `DCIT26_MIDTERM_CAMPUS_COMPANION_AusFitious.zip`)

Include `lib/`, `pubspec.yaml`, `pubspec.lock`, `assets/`, `README.md`.
Exclude `build/` and `.dart_tool/`.

PowerShell command, run from the project folder after all files are merged:

```powershell
Compress-Archive -Path lib,pubspec.yaml,pubspec.lock,assets,README.md `
  -DestinationPath DCIT26_MIDTERM_CAMPUS_COMPANION_AusFitious.zip -Force
```
