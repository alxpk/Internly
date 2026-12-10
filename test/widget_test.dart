import 'package:flutter_test/flutter_test.dart';
import 'package:internly/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Full Internly navigation flow across all Stitch screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const InternlyApp());
    await tester.pumpAndSettle();

    // 1. Landing Screen
    expect(
      find.text('Hey intern lets write our daily intern day'),
      findsOneWidget,
    );
    expect(find.text('Get Started'), findsOneWidget);

    // 2. Navigate to Register Screen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Join Internly'), findsOneWidget);

    // 3. Navigate to Login Screen
    await tester.ensureVisible(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);

    // 4. Submit Login -> HomeShell (Today with OOTD)
    await tester.ensureVisible(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Internship Day 12 of 70'), findsOneWidget);
    expect(find.text("Today's OOTD"), findsOneWidget);
    expect(find.text("Today's Tasks"), findsOneWidget);

    // 5. Switch to Quick Diary via "Add today's diary" action card
    await tester.ensureVisible(find.text("Add today's diary"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Add today's diary"));
    await tester.pumpAndSettle();

    expect(find.text("Today's Diary"), findsOneWidget);
    expect(find.text('What did you work on?'), findsOneWidget);
    expect(find.text('Save Entry'), findsOneWidget);

    // 6. Save Entry -> switches to Journal Calendar tab
    await tester.ensureVisible(find.text('Save Entry'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Entry'));
    await tester.pumpAndSettle();

    expect(find.text('AUGUST 2026'), findsOneWidget);
    expect(find.text('Recent Activity'), findsOneWidget);
    expect(find.text('Database maintenance'), findsOneWidget);

    // 7. Tap Recent Activity -> Journal Log Detail Screen
    await tester.ensureVisible(find.text('Database maintenance'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Database maintenance'));
    await tester.pumpAndSettle();

    expect(find.text('Journal Entry'), findsOneWidget);
    expect(find.text('August 26, 2026'), findsOneWidget);
    expect(find.text('Dr. J. Smith'), findsOneWidget);

    // Pop back to HomeShell
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    // 8. Switch to Progress tab
    await tester.tap(find.byIcon(Icons.leaderboard).first);
    await tester.pumpAndSettle();

    expect(find.text('42%'), findsOneWidget);
    expect(find.text('Day 29 / 70'), findsOneWidget);
    expect(find.text('Skill Development'), findsOneWidget);

    // 9. Switch to Profile tab
    await tester.tap(find.byIcon(Icons.person).first);
    await tester.pumpAndSettle();

    expect(find.text('IT Support Intern at TechCorp'), findsOneWidget);
    expect(find.text('Internship Details'), findsOneWidget);
  });
}
