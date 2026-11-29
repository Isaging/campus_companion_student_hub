// This Flutter version puts Material widgets in the material_ui package.
import 'package:material_ui/material_ui.dart';

/// Displays the student's profile card with all six required fields:
/// Name, Age, Course/Year/Section, About me, Achievements, and Skills.
///
/// Member 1 can place `const StudentProfileSection()` directly inside the
/// main screen's scrollable Column.
class StudentProfileSection extends StatelessWidget {
  const StudentProfileSection({
    super.key,
    // Update these default values with your own details if needed.
    this.name = 'Mike Angelo A. Metillo',
    this.age = '20',
    this.courseYearSection = 'BSCS 2-1',
    this.aboutMe =
        'A Cavite State University student passionate about mobile app '
        'development, clean UI design, and building helpful tools for '
        'everyday campus life.',
    this.achievements = const [
      'Dean\'s Lister',
      'DCIT 26 Practical Exam Contributor',
      'Active Student Organization Member',
    ],
    this.skills = const [
      'Flutter & Dart',
      'UI Design',
      'Problem Solving',
      'Git & GitHub',
      'Team Collaboration',
    ],
  });

  final String name;
  final String age;
  final String courseYearSection;
  final String aboutMe;
  final List<String> achievements;
  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section header with avatar and title.
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: colorScheme.primaryContainer,
                  foregroundColor: colorScheme.onPrimaryContainer,
                  child: const Icon(Icons.person),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Student Profile',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Cavite State University',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),

            // Six required student profile fields.
            _ProfileField(
              icon: Icons.badge_outlined,
              label: 'Name',
              value: name,
            ),
            const SizedBox(height: 12),
            _ProfileField(
              icon: Icons.cake_outlined,
              label: 'Age',
              value: age,
            ),
            const SizedBox(height: 12),
            _ProfileField(
              icon: Icons.school_outlined,
              label: 'Course/Year/Section',
              value: courseYearSection,
            ),
            const SizedBox(height: 12),
            _ProfileField(
              icon: Icons.info_outline,
              label: 'About me',
              value: aboutMe,
            ),
            const SizedBox(height: 16),

            // Achievements field rendered as a bulleted list.
            const _ProfileSectionLabel(
              icon: Icons.emoji_events_outlined,
              label: 'Achievements',
            ),
            const SizedBox(height: 8),
            for (final achievement in achievements)
              Padding(
                padding: const EdgeInsets.only(left: 28, bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(
                      child: Text(achievement, style: textTheme.bodyMedium),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),

            // Skills field rendered with Wrap so chips never overflow horizontally.
            const _ProfileSectionLabel(
              icon: Icons.star_outline,
              label: 'Skills',
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 28),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final skill in skills)
                    Chip(
                      label: Text(skill),
                      backgroundColor: colorScheme.secondaryContainer,
                      labelStyle: textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                      ),
                      side: BorderSide.none,
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable row for single-value profile fields (Name, Age, Course, About me).
class _ProfileField extends StatelessWidget {
  const _ProfileField({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(value, style: textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}

/// Reusable header label for multi-item profile fields (Achievements, Skills).
class _ProfileSectionLabel extends StatelessWidget {
  const _ProfileSectionLabel({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(icon, size: 20, color: colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
