import 'package:go_router/go_router.dart';
import '../../features/authentication/presentation/pages/login_screen.dart';
import '../../features/calendar/presentation/pages/streak_calendar_screen.dart';
import '../../features/code_editor/presentation/pages/code_workspace_screen.dart';
import '../../features/college/presentation/pages/college_hub_screen.dart';
import '../../features/competitions/presentation/pages/duel_1v1_screen.dart';
import '../../features/competitions/presentation/pages/group_comp_screen.dart';
import '../../features/competitions/presentation/pages/squad_2v2_screen.dart';
import '../../features/contests/presentation/pages/contest_detail_screen.dart';
import '../../features/contests/presentation/pages/contest_list_screen.dart';
import '../../features/contests/presentation/pages/create_contest_screen.dart';
import '../../features/dashboard/presentation/pages/dashboard_screen.dart';
import '../../features/friends/presentation/pages/friends_screen.dart';
import '../../features/leaderboard/presentation/pages/leaderboard_screen.dart';
import '../../features/problems/presentation/pages/create_problem_screen.dart';
import '../../features/problems/presentation/pages/problem_list_screen.dart';
import '../../features/profile/presentation/pages/profile_screen.dart';
import '../../features/security/presentation/pages/anti_cheat_hub_screen.dart';
import '../../features/settings/presentation/pages/settings_screen.dart';
import 'route_names.dart';

final appRouter = GoRouter(
  initialLocation: RouteNames.dashboard,
  routes: [
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: RouteNames.dashboard,
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: RouteNames.contests,
      builder: (context, state) => const ContestListScreen(),
    ),
    GoRoute(
      path: RouteNames.contestDetail,
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? 'c_global_1';
        return ContestDetailScreen(contestId: id);
      },
    ),
    GoRoute(
      path: RouteNames.createContest,
      builder: (context, state) => const CreateContestScreen(),
    ),
    GoRoute(
      path: RouteNames.problems,
      builder: (context, state) => const ProblemListScreen(),
    ),
    GoRoute(
      path: RouteNames.createProblem,
      builder: (context, state) => const CreateProblemScreen(),
    ),
    GoRoute(
      path: RouteNames.ide,
      builder: (context, state) => const CodeWorkspaceScreen(),
    ),
    GoRoute(
      path: RouteNames.duel1v1,
      builder: (context, state) => const Duel1v1Screen(),
    ),
    GoRoute(
      path: RouteNames.squad2v2,
      builder: (context, state) => const Squad2v2Screen(),
    ),
    GoRoute(
      path: RouteNames.groupComp,
      builder: (context, state) => const GroupCompScreen(),
    ),
    GoRoute(
      path: RouteNames.leaderboard,
      builder: (context, state) => const LeaderboardScreen(),
    ),
    GoRoute(
      path: RouteNames.calendar,
      builder: (context, state) => const StreakCalendarScreen(),
    ),
    GoRoute(
      path: RouteNames.friends,
      builder: (context, state) => const FriendsScreen(),
    ),
    GoRoute(
      path: RouteNames.college,
      builder: (context, state) => const CollegeHubScreen(),
    ),
    GoRoute(
      path: RouteNames.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: RouteNames.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: RouteNames.security,
      builder: (context, state) => const AntiCheatHubScreen(),
    ),
  ],
);
