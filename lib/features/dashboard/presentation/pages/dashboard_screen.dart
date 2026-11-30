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
import '../../../../shared/data/mock_data.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/models/user_model.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../shared/providers/friends_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final user = auth.user;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWideDesktop = constraints.maxWidth >= 1200;
        final rightPanel = _buildRightUtilityPanel(context, user);

        final dashboardContent = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Top 4 Quick Action Cards
            _buildQuickActionCards(context),
            const SizedBox(height: 20),

            // 2. Upcoming Contests Section
            _buildUpcomingContestsSection(context),
            const SizedBox(height: 20),

            // 3. Bottom Split Section (Active Multiplayer Rooms & Friend Activity)
            _buildBottomSplitSection(context, ref),

            // Stack Right Utility Panel at bottom on Tablet/Mobile (< 1200px)
            if (!isWideDesktop) ...[
              const SizedBox(height: 24),
              rightPanel,
            ],
          ],
        );

        return AppLayout(
          title: 'Dashboard',
          currentRoute: RouteNames.dashboard,
          rightPanel: isWideDesktop ? rightPanel : null,
          child: isWideDesktop
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: dashboardContent,
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: dashboardContent,
                ),
        );
      },
    );
  }

  // ===========================================================================
  // 1. Quick Action Cards (4 Cards)
  // ===========================================================================
  Widget _buildQuickActionCards(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 720;

        final card1 = _buildQuickCard(
          context: context,
          title: '1v1 Duel Arena',
          subtitle: 'Instant Head-to-Head',
          backgroundColor: AppColors.orange,
          textColor: AppColors.textPrimary,
          icon: Icons.people_alt_rounded,
          route: RouteNames.duel1v1,
        );

        final card2 = _buildQuickCard(
          context: context,
          title: 'Create Contest',
          subtitle: '1v1, 2v2 or Group',
          backgroundColor: AppColors.purple,
          textColor: Colors.white,
          icon: Icons.add_circle_outline_rounded,
          route: RouteNames.createContest,
        );

        final card3 = _buildQuickCard(
          context: context,
          title: 'Practice Problems',
          subtitle: 'Solve DSA Challenges',
          backgroundColor: AppColors.yellow,
          textColor: AppColors.textPrimary,
          icon: Icons.code_rounded,
          route: RouteNames.problems,
        );

        final card4 = _buildQuickCard(
          context: context,
          title: 'College Cup',
          subtitle: 'Campus Leaderboard',
          backgroundColor: AppColors.teal,
          textColor: AppColors.textPrimary,
          icon: Icons.school_rounded,
          route: RouteNames.college,
        );

        if (isNarrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: card1),
                  const SizedBox(width: 12),
                  Expanded(child: card2),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: card3),
                  const SizedBox(width: 12),
                  Expanded(child: card4),
                ],
              ),
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: card1),
            const SizedBox(width: 12),
            Expanded(child: card2),
            const SizedBox(width: 12),
            Expanded(child: card3),
            const SizedBox(width: 12),
            Expanded(child: card4),
          ],
        );
      },
    );
  }

  Widget _buildQuickCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required Color backgroundColor,
    required Color textColor,
    required IconData icon,
    required String route,
  }) {
    return InkWell(
      onTap: () => context.go(route),
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: NeoCard(
        backgroundColor: backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        shadowOffset: const Offset(3, 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: textColor.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
              child: Icon(icon, color: textColor, size: 20),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: AppTextStyles.h3.copyWith(
                fontSize: 16,
                color: textColor,
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 11,
                color: textColor.withValues(alpha: 0.8),
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // 2. Upcoming Contests Section
  // ===========================================================================
  Widget _buildUpcomingContestsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                'Upcoming Contests',
                style: AppTextStyles.h2.copyWith(fontSize: 18),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: () => context.go(RouteNames.contests),
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'View all →',
                      style: AppTextStyles.button.copyWith(
                        fontSize: 13,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 680;

            final item1 = _buildContestCard(
              context: context,
              title: 'Weekly Contest',
              subtitle: '(Global - 2h)',
              dateText: 'Dec 1, 2026 • 9:00 PM',
              icon: Icons.public_rounded,
              iconBgColor: const Color(0xFFDDF0FF),
              routeId: 'c_global_1',
            );

            final item2 = _buildContestCard(
              context: context,
              title: 'College Championship',
              subtitle: '(IIT Delhi - 3h)',
              dateText: 'Dec 5, 2026 • 7:00 PM',
              icon: Icons.account_balance_rounded,
              iconBgColor: const Color(0xFFF0E6FF),
              routeId: 'c_college_1',
            );

            final item3 = _buildContestCard(
              context: context,
              title: 'CodeSaif',
              subtitle: '(Rated - 1h)',
              dateText: 'Dec 8, 2026 • 9:00 PM',
              icon: Icons.star_rounded,
              iconBgColor: const Color(0xFFFFF9D6),
              routeId: 'c_weekly_past',
            );

            if (isMobile) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  item1,
                  const SizedBox(height: 12),
                  item2,
                  const SizedBox(height: 12),
                  item3,
                ],
              );
            }

            return Row(
              children: [
                Expanded(child: item1),
                const SizedBox(width: 16),
                Expanded(child: item2),
                const SizedBox(width: 16),
                Expanded(child: item3),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildContestCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String dateText,
    required IconData icon,
    required Color iconBgColor,
    required String routeId,
  }) {
    return InkWell(
      onTap: () => context.go('/contests/$routeId'),
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: NeoCard(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        shadowOffset: const Offset(3, 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.border,
                  width: AppDimensions.borderWidthThin,
                ),
              ),
              child: Icon(icon, color: AppColors.textPrimary, size: 22),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: AppTextStyles.h3.copyWith(fontSize: 16),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              dateText,
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // 3. Bottom Split Section (Active Multiplayer Rooms & Friend Activity)
  // ===========================================================================
  Widget _buildBottomSplitSection(BuildContext context, WidgetRef ref) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 780;

        final leftRoomsCard = _buildActiveMultiplayerRoomsCard(context);
        final rightActivityCard = _buildFriendActivityCard(context, ref);

        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              leftRoomsCard,
              const SizedBox(height: 16),
              rightActivityCard,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 65,
              child: leftRoomsCard,
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 35,
              child: rightActivityCard,
            ),
          ],
        );
      },
    );
  }

  Widget _buildActiveMultiplayerRoomsCard(BuildContext context) {
    return NeoCard(
      padding: const EdgeInsets.all(16),
      shadowOffset: const Offset(3, 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Active Multiplayer Rooms',
                  style: AppTextStyles.h3.copyWith(fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              const NeoBadge(
                text: '● Live',
                backgroundColor: AppColors.teal,
                textColor: AppColors.textPrimary,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Room 1: 1v1
          _buildRoomRow(
            context: context,
            title: '1v1 Fast Match #9421',
            badgeText: '1v1 Arena',
            subtitle: 'AdityaRaj vs CodeMaster',
            buttonText: 'Enter Room',
            onPressed: () => context.go(RouteNames.duel1v1),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),

          // Room 2: 2v2
          _buildRoomRow(
            context: context,
            title: 'Squad War: Binary Beasts vs Cyber Titans',
            badgeText: '2v2 Arena',
            subtitle: '4 Players Connected',
            buttonText: 'View Match',
            onPressed: () => context.go(RouteNames.squad2v2),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),

          // Room 3: Group Lobby
          _buildRoomRow(
            context: context,
            title: 'IIT Delhi Weekly Group Lobby',
            badgeText: 'Group Room',
            subtitle: '10 Coders Solving',
            buttonText: 'View Lobby',
            onPressed: () => context.go(RouteNames.groupComp),
          ),
        ],
      ),
    );
  }

  Widget _buildRoomRow({
    required BuildContext context,
    required String title,
    required String badgeText,
    required String subtitle,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobileRow = constraints.maxWidth < 460;

        if (isMobileRow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.h4.copyWith(
                      fontSize: 14,
                      height: 1.25,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                    strutStyle: const StrutStyle(
                      forceStrutHeight: true,
                      height: 1.25,
                      fontSize: 14,
                    ),
                  ),
                  NeoBadge(
                    text: badgeText,
                    backgroundColor: AppColors.yellow,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: AppTextStyles.bodySmall.copyWith(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              NeoButton(
                text: buttonText,
                variant: NeoButtonVariant.primary,
                height: 36,
                isFullWidth: true,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                onPressed: onPressed,
              ),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                      Text(
                        title,
                        style: AppTextStyles.h4.copyWith(
                          fontSize: 14,
                          height: 1.25,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                        strutStyle: const StrutStyle(
                          forceStrutHeight: true,
                          height: 1.25,
                          fontSize: 14,
                        ),
                      ),
                      NeoBadge(
                        text: badgeText,
                        backgroundColor: AppColors.yellow,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            NeoButton(
              text: buttonText,
              variant: NeoButtonVariant.primary,
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              onPressed: onPressed,
            ),
          ],
        );
      },
    );
  }

  Widget _buildFriendActivityCard(BuildContext context, WidgetRef ref) {
    ref.watch(friendsProvider);

    final activities = [
      _ActivityItem(
        avatarLetter: 'C',
        avatarBgColor: AppColors.purple,
        username: 'CodeMaster',
        action: 'solved',
        timeAgo: '12m ago',
      ),
      _ActivityItem(
        avatarLetter: 'D',
        avatarBgColor: AppColors.teal,
        username: 'DevRush',
        action: 'won a 1v1',
        timeAgo: '45m ago',
      ),
      _ActivityItem(
        avatarLetter: 'A',
        avatarBgColor: AppColors.orange,
        username: 'AryaCoder',
        action: '',
        timeAgo: '2h ago',
      ),
      _ActivityItem(
        avatarLetter: 'A',
        avatarBgColor: AppColors.orange,
        username: 'AryaCoder',
        action: 'extended streak',
        timeAgo: '2h ago',
      ),
    ];

    return NeoCard(
      padding: const EdgeInsets.all(18),
      shadowOffset: const Offset(3, 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Friend Activity',
            style: AppTextStyles.h3.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = activities[index];
              return Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: item.avatarBgColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.border,
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        item.avatarLetter,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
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
                            style: AppTextStyles.bodyMedium.copyWith(fontSize: 13),
                            children: [
                              TextSpan(
                                text: item.username,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              if (item.action.isNotEmpty) ...[
                                const TextSpan(text: ' '),
                                TextSpan(
                                  text: item.action,
                                  style: TextStyle(color: AppColors.textSecondary),
                                ),
                              ],
                            ],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          item.timeAgo,
                          style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 4. Right Utility Panel (Streak Tracker + Trending Companies)
  // ===========================================================================
  Widget _buildRightUtilityPanel(BuildContext context, UserModel? user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildStreakTrackerCard(context, user),
        const SizedBox(height: 16),
        _buildTrendingCompaniesCard(context),
      ],
    );
  }

  Widget _buildStreakTrackerCard(BuildContext context, UserModel? user) {
    final streakDays = user?.streak ?? 18;

    return NeoCard(
      padding: const EdgeInsets.all(16),
      shadowOffset: const Offset(3, 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Streak Tracker',
            style: AppTextStyles.h3.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 14),

          // Flame & Streak Count Header
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.local_fire_department_rounded,
                  color: AppColors.orange,
                  size: 28,
                ),
                const SizedBox(width: 8),
                Text(
                  '$streakDays Day Streak',
                  style: AppTextStyles.h2.copyWith(fontSize: 20),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Month Selector Row: < December 2026 >
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.chevron_left_rounded, size: 20, color: AppColors.textPrimary),
              Text(
                'December 2026',
                style: AppTextStyles.button.copyWith(fontSize: 14),
              ),
              const Icon(Icons.chevron_right_rounded, size: 20, color: AppColors.textPrimary),
            ],
          ),
          const SizedBox(height: 12),

          // 7-Column Calendar Grid: S M T W T F S
          Row(
            children: const [
              Expanded(child: _CalendarHeaderCell(day: 'S')),
              Expanded(child: _CalendarHeaderCell(day: 'M')),
              Expanded(child: _CalendarHeaderCell(day: 'T')),
              Expanded(child: _CalendarHeaderCell(day: 'W')),
              Expanded(child: _CalendarHeaderCell(day: 'T')),
              Expanded(child: _CalendarHeaderCell(day: 'F')),
              Expanded(child: _CalendarHeaderCell(day: 'S')),
            ],
          ),
          const SizedBox(height: 8),

          // Calendar Days Grid (5 rows of 7 days: Days 1 to 31 for Dec 2026 starting Tue)
          _buildCalendarGrid(),
          const SizedBox(height: 14),

          // Centered Motivational Subtext
          Center(
            child: Text(
              'Keep it up!',
              style: AppTextStyles.button.copyWith(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),

          // Weekly Target Section
          Text(
            'Weekly Target',
            style: AppTextStyles.h4.copyWith(fontSize: 14),
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Expanded(child: Center(child: _WeeklyTargetCell(dayNum: '1', isCompleted: true))),
              Expanded(child: Center(child: _WeeklyTargetCell(dayNum: '2', isCompleted: true))),
              Expanded(child: Center(child: _WeeklyTargetCell(dayNum: '3', isCompleted: true))),
              Expanded(child: Center(child: _WeeklyTargetCell(dayNum: '4', isCompleted: true))),
              Expanded(child: Center(child: _WeeklyTargetCell(dayNum: '5', isCompleted: true))),
              Expanded(child: Center(child: _WeeklyTargetCell(dayNum: '6', isCompleted: false))),
              Expanded(child: Center(child: _WeeklyTargetCell(dayNum: '7', isCompleted: false))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    // Dec 1 2026 is Tuesday -> Index 2 in S M T W T F S (0=Sun, 1=Mon, 2=Tue)
    // Days 5, 6: Flame Icon
    // Days 8, 9, 10, 11, 12: Checkmark Icon
    final List<Widget> dayWidgets = [];

    // Blank cells before Dec 1 (Sun, Mon)
    dayWidgets.add(const SizedBox(width: 26, height: 26));
    dayWidgets.add(const SizedBox(width: 26, height: 26));

    for (int day = 1; day <= 31; day++) {
      if (day == 5 || day == 6) {
        dayWidgets.add(
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: AppColors.orange,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.border, width: 1.2),
            ),
            child: const Icon(
              Icons.local_fire_department_rounded,
              color: Colors.white,
              size: 14,
            ),
          ),
        );
      } else if (day >= 8 && day <= 12) {
        dayWidgets.add(
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: AppColors.orange,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.border, width: 1.2),
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 14,
            ),
          ),
        );
      } else {
        dayWidgets.add(
          SizedBox(
            width: 26,
            height: 26,
            child: Center(
              child: Text(
                '$day',
                style: AppTextStyles.bodySmall.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
        );
      }
    }

    // Build 5 rows of 7 items
    final List<Widget> rows = [];
    for (int i = 0; i < dayWidgets.length; i += 7) {
      final chunk = dayWidgets.sublist(i, (i + 7 > dayWidgets.length) ? dayWidgets.length : i + 7);
      while (chunk.length < 7) {
        chunk.add(const SizedBox(width: 26, height: 26));
      }
      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(
            children: chunk.map((w) => Expanded(child: Center(child: w))).toList(),
          ),
        ),
      );
    }

    return Column(children: rows);
  }

  Widget _buildTrendingCompaniesCard(BuildContext context) {
    final companies = MockData.trendingCompanies;

    return NeoCard(
      padding: const EdgeInsets.all(16),
      shadowOffset: const Offset(3, 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Expanded(
                child: Text(
                  'Trending Companies',
                  style: AppTextStyles.h3.copyWith(fontSize: 17),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4EE),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: const Icon(Icons.chevron_left_rounded, size: 16),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4EE),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: const Icon(Icons.chevron_right_rounded, size: 16),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F4EE),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: Row(
              children: [
                const Icon(Icons.search_rounded, size: 18, color: AppColors.textSecondary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Search for a company...',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Subtitle
          Text(
            'Trending in interviews this week.',
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),

          // Companies List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: companies.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final comp = companies[index];
              return Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: comp.logoBgColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.border,
                        width: 1.2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        comp.logoLetter,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          comp.name,
                          style: AppTextStyles.button.copyWith(fontSize: 13),
                        ),
                        Text(
                          comp.questionCount,
                          style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.north_east_rounded,
                        size: 14,
                        color: AppColors.orange,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        comp.trendCount,
                        style: AppTextStyles.button.copyWith(
                          fontSize: 13,
                          color: AppColors.orange,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

// Private helper classes
class _ActivityItem {
  final String avatarLetter;
  final Color avatarBgColor;
  final String username;
  final String action;
  final String timeAgo;

  const _ActivityItem({
    required this.avatarLetter,
    required this.avatarBgColor,
    required this.username,
    required this.action,
    required this.timeAgo,
  });
}

class _CalendarHeaderCell extends StatelessWidget {
  final String day;
  const _CalendarHeaderCell({required this.day});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 26,
      child: Center(
        child: Text(
          day,
          style: AppTextStyles.bodySmall.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _WeeklyTargetCell extends StatelessWidget {
  final String dayNum;
  final bool isCompleted;

  const _WeeklyTargetCell({
    required this.dayNum,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: isCompleted ? AppColors.teal : const Color(0xFFE8E8E2),
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.border,
          width: 1.5,
        ),
      ),
      child: Center(
        child: isCompleted
            ? const Icon(
                Icons.check_rounded,
                color: AppColors.textPrimary,
                size: 15,
              )
            : Text(
                dayNum,
                style: AppTextStyles.bodySmall.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
      ),
    );
  }
}
