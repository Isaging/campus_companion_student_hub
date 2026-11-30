// This Flutter version puts Material widgets in the material_ui package.
import 'package:material_ui/material_ui.dart';

/// A reusable "About" dialog for Campus Companion.
/// Member 1 opens it from the main screen with showDialog().
class CompanionInfoDialog extends StatelessWidget {
  const CompanionInfoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // Material 3 styles the dialog using the app's theme automatically.
      title: const Text('About Campus Companion'),
      content: ConstrainedBox(
        // A fixed max height makes the text area scroll instead of overflow.
        constraints: const BoxConstraints(maxHeight: 320),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min, // Use only the space we need.
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Local image: declared in pubspec.yaml under flutter: assets:.
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/ilovecvsu.jpg',
                  width: 240,
                  height: 160,
                  // Contain keeps the whole CVSU sign visible (wide photo).
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Campus Companion is a student hub designed to keep your '
                'campus life in one place. Use it to review your profile, '
                'save quick notes, and find important information without '
                'juggling multiple apps.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'The profile section shows the basic details a student needs '
                'at a glance, such as name, student number, course, and year '
                'level. The quick list section lets you type an item and add '
                'it with a single tap, so reminders stay organized while you '
                'move between classes, projects, and organization activities.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'This dialog is a separate reusable widget. Because it owns '
                'its own layout, the main screen only has to call showDialog '
                'and does not need to know how the image or text are built. '
                'That keeps each group member\'s file independent and easy '
                'to explain during the practical exam. Scroll down to read '
                'the rest of this description, then use the Close button '
                'below to return to the main screen.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton.icon(
          // Popping the route removes the dialog and returns to the screen.
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
          label: const Text('Close'),
        ),
      ],
    );
  }
}
