import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/router/route_names.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';

class AppSidebar extends StatelessWidget {
  final String currentRoute;
  final bool isCompact;

  const AppSidebar({
    super.key,
    required this.currentRoute,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isCompact ? 76 : 220,
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        border: Border.all(
          color: AppColors.border,
          width: AppDimensions.borderWidth,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            offset: AppDimensions.shadowOffsetMedium,
            blurRadius: 0,
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 8 : 12,
        vertical: 16,
      ),
      child: Column(
        crossAxisAlignment:
            isCompact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          // Logo Section
          _buildLogo(context),
          const SizedBox(height: 20),

          // Nav Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildNavItem(
                  context,
                  icon: Icons.home_rounded,
                  label: 'Home',
                  route: RouteNames.dashboard,
                  isActive: currentRoute == RouteNames.dashboard,
                  accentColor: AppColors.yellow,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.emoji_events_rounded,
                  label: 'Contest',
                  route: RouteNames.contests,
                  isActive: currentRoute.startsWith(RouteNames.contests) ||
                      currentRoute == RouteNames.createContest,
                  accentColor: AppColors.yellow,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.sports_kabaddi_rounded,
                  label: '1v1',
                  route: RouteNames.duel1v1,
                  isActive: currentRoute == RouteNames.duel1v1,
                  accentColor: AppColors.orange,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.group_work_rounded,
                  label: '2v2 Squad',
                  route: RouteNames.squad2v2,
                  isActive: currentRoute == RouteNames.squad2v2,
                  accentColor: AppColors.orange,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.groups_rounded,
                  label: 'Group Room',
                  route: RouteNames.groupComp,
                  isActive: currentRoute == RouteNames.groupComp,
                  accentColor: AppColors.orange,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.school_rounded,
                  label: 'College Hub',
                  route: RouteNames.college,
                  isActive: currentRoute == RouteNames.college,
                  accentColor: AppColors.teal,
                ),

                // Practice Section Header & Sub-items
                if (!isCompact)
                  Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 4, left: 12),
                    child: Text(
                      'PRACTICE',
                      style: AppTextStyles.badge.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textMuted,
                        letterSpacing: 1.0,
                      ),
                    ),
                  )
                else
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    child: Divider(thickness: 1, height: 1),
                  ),

                _buildNavItem(
                  context,
                  icon: Icons.account_tree_rounded,
                  label: 'DSA',
                  route: '${RouteNames.problems}?category=DSA',
                  isActive: currentRoute.contains('category=DSA') ||
                      (currentRoute == RouteNames.problems && !currentRoute.contains('category=')),
                  accentColor: AppColors.yellow,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.storage_rounded,
                  label: 'SQL',
                  route: '${RouteNames.problems}?category=SQL',
                  isActive: currentRoute.contains('category=SQL'),
                  accentColor: AppColors.yellow,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.api_rounded,
                  label: 'API',
                  route: '${RouteNames.problems}?category=API',
                  isActive: currentRoute.contains('category=API'),
                  accentColor: AppColors.yellow,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.view_in_ar_rounded,
                  label: 'OOP',
                  route: '${RouteNames.problems}?category=OOP',
                  isActive: currentRoute.contains('category=OOP'),
                  accentColor: AppColors.yellow,
                ),

                _buildNavItem(
                  context,
                  icon: Icons.bar_chart_rounded,
                  label: 'Ranking',
                  route: RouteNames.leaderboard,
                  isActive: currentRoute == RouteNames.leaderboard,
                  accentColor: AppColors.yellow,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.people_alt_rounded,
                  label: 'Friend',
                  route: RouteNames.friends,
                  isActive: currentRoute == RouteNames.friends,
                  accentColor: AppColors.yellow,
                ),
              ],
            ),
          ),

          // Bottom Version Pill matching reference image: purple chip "CodeArena v1.0.0"
          if (!isCompact)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.purple,
                borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                border: Border.all(
                  color: AppColors.border,
                  width: AppDimensions.borderWidthThin,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadow,
                    offset: Offset(1.5, 1.5),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'CodeArena v1.0.0',
                  style: AppTextStyles.badge.copyWith(
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    if (isCompact) {
      return Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.yellow,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          border: Border.all(
            color: AppColors.border,
            width: AppDimensions.borderWidth,
          ),
        ),
        child: const Center(
          child: Text(
            '</>',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      );
    }

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.yellow,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: AppColors.border,
              width: AppDimensions.borderWidthThin,
            ),
          ),
          child: const Text(
            '</>',
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 14,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CodeArena',
                style: AppTextStyles.h3.copyWith(fontSize: 16),
              ),
              Text(
                'Code. Compete. Grow.',
                style: AppTextStyles.bodySmall.copyWith(
                  fontSize: 10,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
    required bool isActive,
    Color accentColor = AppColors.yellow,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: InkWell(
        onTap: () => context.go(route),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? 10 : 12,
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: isActive ? accentColor : Colors.transparent,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
            border: isActive
                ? Border.all(
                    color: AppColors.border,
                    width: AppDimensions.borderWidth,
                  )
                : null,
            boxShadow: isActive
                ? const [
                    BoxShadow(
                      color: AppColors.shadow,
                      offset: Offset(2, 2),
                      blurRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment:
                isCompact ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Icon(
                icon,
                size: 18,
                color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
              ),
              if (!isCompact) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: AppTextStyles.button.copyWith(
                      fontSize: 13,
                      fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
                      color: isActive
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
