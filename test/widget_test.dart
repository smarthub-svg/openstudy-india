import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openstudy_india/app/open_study_app.dart';

void main() {
  testWidgets('shows the app dashboard in English by default', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: OpenStudyApp()));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to your study space'), findsOneWidget);
    expect(find.text('Mathematics'), findsOneWidget);
    expect(find.text('Practice'), findsWidgets);
  });

  testWidgets('opens offline notes from the content pack', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: OpenStudyApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Study Notes').first);
    await tester.pumpAndSettle();

    expect(
      find.text('Adding fractions with different denominators'),
      findsOneWidget,
    );
  });

  testWidgets('switches the interface to Hindi', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: OpenStudyApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('हिन्दी'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('होम').first);
    await tester.pumpAndSettle();
    expect(find.text('आपके अध्ययन स्थान में स्वागत है'), findsOneWidget);
  });
}
