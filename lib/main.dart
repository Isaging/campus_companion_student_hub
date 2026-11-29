// This Flutter version puts Material widgets in the material_ui package.
import 'package:material_ui/material_ui.dart';

import 'student_hub_screen.dart';

void main() {
  runApp(const CampusCompanionApp());
}

/// Root widget of the Campus Companion: Student Hub application.
/// Sets up [MaterialApp], the Material 3 theme, and the home screen.
class CampusCompanionApp extends StatelessWidget {
  const CampusCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Companion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Green seed color inspired by Cavite State University.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
        ),
      ),
      home: const StudentHubScreen(),
    );
  }
}
