import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled2/app/app.dart';
import 'package:untitled2/features/calendar/presentation/pages/streak_calendar_screen.dart';
import 'package:untitled2/features/code_editor/presentation/pages/code_workspace_screen.dart';
import 'package:untitled2/features/college/presentation/pages/college_hub_screen.dart';
import 'package:untitled2/features/competitions/presentation/pages/duel_1v1_screen.dart';
import 'package:untitled2/features/competitions/presentation/pages/group_comp_screen.dart';
import 'package:untitled2/features/competitions/presentation/pages/squad_2v2_screen.dart';
import 'package:untitled2/features/contests/presentation/pages/contest_detail_screen.dart';
import 'package:untitled2/features/contests/presentation/pages/contest_list_screen.dart';
import 'package:untitled2/features/contests/presentation/pages/create_contest_screen.dart';
import 'package:untitled2/features/friends/presentation/pages/friends_screen.dart';
import 'package:untitled2/features/leaderboard/presentation/pages/leaderboard_screen.dart';
import 'package:untitled2/features/problems/presentation/pages/create_problem_screen.dart';
import 'package:untitled2/features/problems/presentation/pages/problem_list_screen.dart';
import 'package:untitled2/features/profile/presentation/pages/profile_screen.dart';
import 'package:untitled2/features/security/presentation/pages/anti_cheat_hub_screen.dart';
import 'package:untitled2/features/settings/presentation/pages/settings_screen.dart';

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

    // Navigate back to Dashboard to leave clean state
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
  });

  testWidgets('Comprehensive mobile responsive layout audit across all screens at 360px and 320px', (WidgetTester tester) async {
    addTearDown(() => tester.view.resetPhysicalSize());

    for (final width in [360.0, 320.0]) {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1.0;

      final screens = <String, Widget>{
        'FriendsScreen': const FriendsScreen(),
        'CollegeHubScreen': const CollegeHubScreen(),
        'GroupCompScreen': const GroupCompScreen(),
        'Squad2v2Screen': const Squad2v2Screen(),
        'Duel1v1Screen': const Duel1v1Screen(),
        'ContestListScreen': const ContestListScreen(),
        'ContestDetailScreen': const ContestDetailScreen(contestId: 'c1'),
        'CreateContestScreen': const CreateContestScreen(),
        'ProblemListScreen': const ProblemListScreen(),
        'CreateProblemScreen': const CreateProblemScreen(),
        'CodeWorkspaceScreen': const CodeWorkspaceScreen(),
        'LeaderboardScreen': const LeaderboardScreen(),
        'ProfileScreen': const ProfileScreen(),
        'SettingsScreen': const SettingsScreen(),
        'AntiCheatHubScreen': const AntiCheatHubScreen(),
        'StreakCalendarScreen': const StreakCalendarScreen(),
      };

      for (final entry in screens.entries) {
        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp(
              home: entry.value,
            ),
          ),
        );
        await tester.pump();
        final err = tester.takeException();
        expect(err, isNull, reason: 'RenderFlex overflow or exception on ${entry.key} at ${width}px');
      }
    }
  });
}
