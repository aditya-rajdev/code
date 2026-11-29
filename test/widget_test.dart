import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled2/app/app.dart';

void main() {
  testWidgets('CodeArena smoke test', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      const ProviderScope(
        child: CodeArenaApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Verify app renders with Dashboard and CodeArena branding
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Weekly Contest'), findsWidgets);
    expect(find.text('AdityaRaj'), findsWidgets);
  });
}
