// This Flutter version puts Material widgets in the material_ui package.
import 'package:material_ui/material_ui.dart';

import 'companion_info_dialog.dart';
import 'quick_list_section.dart';
import 'student_profile_section.dart';

/// Main Student Hub screen owned by Member 1 (Joyce).
///
/// Brings together the app bar, greeting banner (with "Hello World!"),
/// Member 2's profile and quick list sections, and the "About Campus Companion"
/// button that opens Member 3's [CompanionInfoDialog].
class StudentHubScreen extends StatelessWidget {
  const StudentHubScreen({super.key});

  /// Opens Member 3's reusable About dialog using Flutter's [showDialog].
  void _openAboutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => const CompanionInfoDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Companion'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            onPressed: () => _openAboutDialog(context),
            icon: const Icon(Icons.info_outline),
            tooltip: 'About',
          ),
        ],
      ),
      // SafeArea keeps content clear of system notches and navigation bars,
      // while SingleChildScrollView prevents bottom overflow on small screens
      // or when many tasks are added to the Quick List.
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome / greeting banner with the required "Hello World!" text.
              Card(
                elevation: 0,
                color: colorScheme.primaryContainer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.surface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Hello World!',
                          style: textTheme.labelLarge?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Welcome to Campus Companion',
                        style: textTheme.headlineSmall?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Your Student Hub for checking your profile, '
                        'organizing quick campus tasks, and staying on track.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Member 2: Student Profile section (all six required fields).
              const StudentProfileSection(),
              const SizedBox(height: 16),

              // Member 2: Quick List / Campus Tasks input and dynamic list.
              const QuickListSection(),
              const SizedBox(height: 16),

              // Member 1 owns this button, which opens Member 3's About dialog.
              FilledButton.tonalIcon(
                onPressed: () => _openAboutDialog(context),
                icon: const Icon(Icons.info_outline),
                label: const Text('About Campus Companion'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
