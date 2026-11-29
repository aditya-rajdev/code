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

  testWidgets('Practice tracks sidebar highlight and filter sync test', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      const ProviderScope(
        child: CodeArenaApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Helper to check if a sidebar item is highlighted (has yellow background)
    bool isItemHighlighted(String label) {
      final textFinder = find.text(label);
      final animatedContainers = find.ancestor(
        of: textFinder,
        matching: find.byType(AnimatedContainer),
      );
      if (animatedContainers.evaluate().isEmpty) return false;
      final widget = tester.widget<AnimatedContainer>(animatedContainers.first);
      final decoration = widget.decoration as BoxDecoration?;
      return decoration?.color == const Color(0xFFFFD93D);
    }

    // Click on OOP in the sidebar
    await tester.tap(find.text('OOP'));
    await tester.pumpAndSettle();

    expect(find.text('Practice Problems (OOP)'), findsOneWidget);
    expect(isItemHighlighted('OOP'), isTrue);
    expect(isItemHighlighted('DSA'), isFalse);
    expect(isItemHighlighted('SQL'), isFalse);
    expect(isItemHighlighted('API'), isFalse);

    // Click on SQL in the sidebar
    await tester.tap(find.text('SQL'));
    await tester.pumpAndSettle();

    expect(find.text('Practice Problems (SQL)'), findsOneWidget);
    expect(isItemHighlighted('SQL'), isTrue);
    expect(isItemHighlighted('OOP'), isFalse);
    expect(isItemHighlighted('DSA'), isFalse);
    expect(isItemHighlighted('API'), isFalse);

    // Click on API in the sidebar
    await tester.tap(find.text('API'));
    await tester.pumpAndSettle();

    expect(find.text('Practice Problems (API)'), findsOneWidget);
    expect(isItemHighlighted('API'), isTrue);
    expect(isItemHighlighted('SQL'), isFalse);
    expect(isItemHighlighted('OOP'), isFalse);
    expect(isItemHighlighted('DSA'), isFalse);

    // Click on DSA in the sidebar
    await tester.tap(find.text('DSA'));
    await tester.pumpAndSettle();

    expect(find.text('Practice Problems (DSA)'), findsOneWidget);
    expect(isItemHighlighted('DSA'), isTrue);
    expect(isItemHighlighted('API'), isFalse);
    expect(isItemHighlighted('SQL'), isFalse);
    expect(isItemHighlighted('OOP'), isFalse);

    // Clear filter chip (Filtered Track: DSA ×)
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Practice Problems'), findsOneWidget);
    // On /problems without category, sidebar falls back to highlighting DSA
    expect(isItemHighlighted('DSA'), isTrue);
    expect(isItemHighlighted('SQL'), isFalse);
    expect(isItemHighlighted('API'), isFalse);
    expect(isItemHighlighted('OOP'), isFalse);
  });
}
