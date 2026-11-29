import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_badge.dart';
import '../../../../core/widgets/neo_button.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/models/contest_model.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../shared/providers/contest_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final user = auth.user;
    final contests = ref.watch(contestListProvider);

    return AppLayout(
      title: 'Dashboard',
      currentRoute: RouteNames.dashboard,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome Header & Quick Stats Row matching reference image
            _buildWelcomeAndStatsHeader(context, user),
            const SizedBox(height: 16),

            // Featured Weekly Contest Banner with Checkered Pattern Accent matching reference image
            _buildFeaturedContestBanner(context, ref),
            const SizedBox(height: 20),

            // Quick Actions Bar
            _buildQuickActions(context),
            const SizedBox(height: 24),

            // Upcoming Contests Section matching reference image
            _buildUpcomingContestsSection(context, contests),
            const SizedBox(height: 24),

            // Two-column section: Live Multiplayer Competitions & Friend Activity
            _buildLiveBattlesAndActivity(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeAndStatsHeader(BuildContext context, dynamic user) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 650;

        final welcomeColumn = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back, ${user?.username ?? "AdityaRaj"} 👋',
              style: AppTextStyles.h1.copyWith(fontSize: 26),
            ),
            const SizedBox(height: 4),
            Text(
              'Keep coding, keep climbing!',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
            ),
          ],
        );

        final statsRow = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStatCard(
              icon: Icons.emoji_events_rounded,
              iconColor: AppColors.yellow,
              value: '${user?.rating ?? 1247}',
              label: 'Rating',
            ),
            const SizedBox(width: 12),
            _buildStatCard(
              icon: Icons.local_fire_department_rounded,
              iconColor: AppColors.orange,
              value: '${user?.streak ?? 14}',
              label: 'Streak',
            ),
            const SizedBox(width: 12),
            _buildStatCard(
              icon: Icons.rocket_launch_rounded,
              iconColor: AppColors.blue,
              value: user?.globalRank ?? 'Top 5%',
              label: 'Global',
            ),
          ],
        );

        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              welcomeColumn,
              const SizedBox(height: 14),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: statsRow,
              ),
            ],
          );
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: welcomeColumn),
            statsRow,
          ],
        );
      },
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return NeoCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      borderRadius: AppDimensions.radiusMedium,
      shadowOffset: const Offset(2.5, 2.5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: Icon(icon, color: AppColors.textPrimary, size: 20),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTextStyles.h3.copyWith(fontSize: 16),
          ),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedContestBanner(BuildContext context, WidgetRef ref) {
    return NeoCard(
      padding: EdgeInsets.zero,
      backgroundColor: AppColors.yellow,
      borderRadius: AppDimensions.radiusLarge,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge - 2),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 600;

            return Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                            border: Border.all(color: AppColors.border, width: 2),
                          ),
                          child: const Icon(Icons.emoji_events_rounded, size: 32, color: AppColors.textPrimary),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Weekly Contest',
                                style: AppTextStyles.h2.copyWith(fontSize: 22),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Starts in 2d 14h 32m',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        NeoButton(
                          text: 'Register →',
                          variant: NeoButtonVariant.dark,
                          onPressed: () {
                            ref.read(contestListProvider.notifier).toggleRegistration('c_global_1');
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Registered for Weekly Contest! Check your schedule.'),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // Checkered Flag Neo-Brutalist Pattern Accent matching reference image
                if (!isMobile)
                  Container(
                    width: 70,
                    height: 100,
                    decoration: const BoxDecoration(
                      border: Border(left: BorderSide(color: AppColors.border, width: 2)),
                    ),
                    child: CustomPaint(
                      painter: _CheckeredFlagPainter(),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;

        final actions = [
          _buildActionCard(
            context,
            title: '1v1 Duel Arena',
            subtitle: 'Instant Head-to-Head',
            color: AppColors.orange,
            icon: Icons.sports_kabaddi_rounded,
            route: RouteNames.duel1v1,
          ),
          _buildActionCard(
            context,
            title: 'Create Contest',
            subtitle: '1v1, 2v2 or Group',
            color: AppColors.purple,
            icon: Icons.add_circle_outline_rounded,
            route: RouteNames.createContest,
            textColor: Colors.white,
          ),
          _buildActionCard(
            context,
            title: 'Practice Problems',
            subtitle: 'Solve DSA Challenges',
            color: AppColors.yellow,
            icon: Icons.code_rounded,
            route: RouteNames.problems,
          ),
          _buildActionCard(
            context,
            title: 'College Cup',
            subtitle: 'Campus Leaderboard',
            color: AppColors.teal,
            icon: Icons.school_rounded,
            route: RouteNames.college,
          ),
        ];

        if (isMobile) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: actions.map((a) => Padding(padding: const EdgeInsets.only(right: 12), child: SizedBox(width: 180, child: a))).toList(),
            ),
          );
        }

        return Row(
          children: actions.map((a) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: a))).toList(),
        );
      },
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
    required String route,
    Color textColor = AppColors.textPrimary,
  }) {
    return NeoCard(
      backgroundColor: color,
      padding: const EdgeInsets.all(14),
      borderRadius: AppDimensions.radiusMedium,
      onTap: () => context.go(route),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: textColor, size: 24),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppTextStyles.h4.copyWith(color: textColor, fontSize: 14),
          ),
          Text(
            subtitle,
            style: AppTextStyles.bodySmall.copyWith(
              color: textColor.withValues(alpha: 0.8),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingContestsSection(BuildContext context, List<ContestModel> contests) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Upcoming Contests', style: AppTextStyles.h3),
            TextButton(
              onPressed: () => context.go(RouteNames.contests),
              child: Text(
                'View all →',
                style: AppTextStyles.button.copyWith(color: AppColors.textPrimary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Grid cards matching reference image
        LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 750;

            final cards = [
              _buildUpcomingCard(
                title: 'Weekly Contest',
                scope: '(Global - 2h)',
                date: 'Dec 1, 2026 • 9:00 PM',
                icon: Icons.public_rounded,
                iconColor: AppColors.blue,
              ),
              _buildUpcomingCard(
                title: 'College Championship',
                scope: '(IIT Delhi - 3h)',
                date: 'Dec 5, 2026 • 7:00 PM',
                icon: Icons.account_balance_rounded,
                iconColor: AppColors.purple,
              ),
              _buildUpcomingCard(
                title: 'CodeSaif',
                scope: '(Rated - 1h)',
                date: 'Dec 8, 2026 • 9:00 PM',
                icon: Icons.star_rounded,
                iconColor: AppColors.yellow,
              ),
            ];

            if (isMobile) {
              return Column(
                children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 12), child: c)).toList(),
              );
            }

            return Row(
              children: cards.map((c) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: c))).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildUpcomingCard({
    required String title,
    required String scope,
    required String date,
    required IconData icon,
    required Color iconColor,
  }) {
    return NeoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: AppDimensions.radiusMedium,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: Icon(icon, color: AppColors.textPrimary, size: 22),
          ),
          const SizedBox(height: 12),
          Text(title, style: AppTextStyles.h4),
          const SizedBox(height: 2),
          Text(scope, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          Text(date, style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildLiveBattlesAndActivity(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 980;

        final left = NeoCard(
          padding: const EdgeInsets.all(20),
          borderRadius: AppDimensions.radiusMedium,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Active Multiplayer Rooms',
                      style: AppTextStyles.h3.copyWith(fontSize: 18),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  NeoBadge.live(),
                ],
              ),
              const SizedBox(height: 14),
              _buildRoomTile(
                context,
                title: '1v1 Fast Match #9421',
                type: 'Duel Arena',
                players: 'AdityaRaj vs CodeMaster',
                actionText: 'Enter Room',
                route: RouteNames.duel1v1,
              ),
              const Divider(height: 20),
              _buildRoomTile(
                context,
                title: 'Squad War: Binary Beasts vs Cyber Titans',
                type: '2v2 Arena',
                players: '4 Players Connected',
                actionText: 'View Match',
                route: RouteNames.squad2v2,
              ),
              const Divider(height: 20),
              _buildRoomTile(
                context,
                title: 'IIT Delhi Weekly Group Lobby',
                type: 'Group Room',
                players: '10 Coders Solving',
                actionText: 'View Lobby',
                route: RouteNames.groupComp,
              ),
            ],
          ),
        );

        final right = NeoCard(
          padding: const EdgeInsets.all(20),
          borderRadius: AppDimensions.radiusMedium,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Friend Activity',
                      style: AppTextStyles.h3.copyWith(fontSize: 18),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go(RouteNames.friends),
                    child: Text('Friends →', style: AppTextStyles.button.copyWith(fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildActivityTile(
                avatar: 'C',
                username: 'CodeMaster',
                action: 'solved "Longest Subarray with Sum K"',
                time: '12m ago',
                color: AppColors.purple,
              ),
              const SizedBox(height: 12),
              _buildActivityTile(
                avatar: 'D',
                username: 'DevRush',
                action: 'won a 1v1 Duel against ByteWizard (+25 rating)',
                time: '45m ago',
                color: AppColors.teal,
              ),
              const SizedBox(height: 12),
              _buildActivityTile(
                avatar: 'A',
                username: 'AryaCoder',
                action: 'extended coding streak to 41 days! 🔥',
                time: '2h ago',
                color: AppColors.orange,
              ),
            ],
          ),
        );

        if (isMobile) {
          return Column(
            children: [
              left,
              const SizedBox(height: 16),
              right,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: left),
            const SizedBox(width: 16),
            Expanded(flex: 2, child: right),
          ],
        );
      },
    );
  }

  Widget _buildRoomTile(
    BuildContext context, {
    required String title,
    required String type,
    required String players,
    required String actionText,
    required String route,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Text(title, style: AppTextStyles.h4.copyWith(fontSize: 14)),
                  NeoBadge(
                    text: type,
                    backgroundColor: AppColors.yellow,
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(players, style: AppTextStyles.bodySmall),
            ],
          ),
        ),
        NeoButton(
          text: actionText,
          variant: NeoButtonVariant.primary,
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          onPressed: () => context.go(route),
        ),
      ],
    );
  }

  Widget _buildActivityTile({
    required String avatar,
    required String username,
    required String action,
    required String time,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: Center(
            child: Text(
              avatar,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
                  children: [
                    TextSpan(text: username, style: const TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(text: ' $action'),
                  ],
                ),
              ),
              Text(time, style: AppTextStyles.bodySmall.copyWith(fontSize: 10, color: AppColors.textMuted)),
            ],
          ),
        ),
      ],
    );
  }
}

class _CheckeredFlagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const int cols = 4;
    const int rows = 6;
    final double cellW = size.width / cols;
    final double cellH = size.height / rows;

    final paintBlack = Paint()..color = AppColors.border;
    final paintYellow = Paint()..color = AppColors.yellow;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final rect = Rect.fromLTWH(c * cellW, r * cellH, cellW, cellH);
        canvas.drawRect(rect, (r + c) % 2 == 0 ? paintBlack : paintYellow);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
