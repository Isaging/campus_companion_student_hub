import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:campus_companion_student_hub/main.dart';

void main() {
  testWidgets('Campus Companion renders main screen, list, and About dialog', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusCompanionApp());

    // Main screen structure: app name, greeting, and "Hello World!".
    expect(find.text('Campus Companion'), findsOneWidget);
    expect(find.text('Hello World!'), findsOneWidget);
    expect(find.text('Welcome to Campus Companion'), findsOneWidget);

    // Member 2: Student Profile required labels.
    expect(find.text('Student Profile'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Age'), findsOneWidget);
    expect(find.text('Course/Year/Section'), findsOneWidget);
    expect(find.text('About me'), findsOneWidget);
    expect(find.text('Achievements'), findsOneWidget);
    expect(find.text('Skills'), findsOneWidget);

    // Member 2: Quick List add & empty-input validation.
    final textField = find.byType(TextField);
    final addButton = find.text('ADD');
    await tester.ensureVisible(textField);

    // Whitespace-only input should be ignored.
    await tester.enterText(textField, '   ');
    await tester.tap(addButton);
    await tester.pump();
    expect(find.text('0 items'), findsOneWidget);

    // Valid items should be appended and clear the field.
    await tester.enterText(textField, 'Review DCIT 26 notes');
    await tester.tap(addButton);
    await tester.pump();
    expect(find.text('Review DCIT 26 notes'), findsOneWidget);
    expect(find.text('1 item'), findsOneWidget);

    await tester.enterText(textField, 'Submit midterm ZIP');
    await tester.tap(addButton);
    await tester.pump();
    expect(find.text('Submit midterm ZIP'), findsOneWidget);
    expect(find.text('2 items'), findsOneWidget);

    // Member 1 button opens Member 3's About dialog, and Close dismisses it.
    final aboutButton = find.text('About Campus Companion');
    await tester.ensureVisible(aboutButton);
    await tester.tap(aboutButton);
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
}
