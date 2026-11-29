import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_badge.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/models/leaderboard_entry.dart';
import '../../../../shared/providers/leaderboard_provider.dart';

class LeaderboardScreen extends ConsumerWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lbState = ref.watch(leaderboardStateProvider);
    final lbNotifier = ref.read(leaderboardStateProvider.notifier);
    final entries = ref.watch(currentLeaderboardEntriesProvider);

    return AppLayout(
      title: 'Leaderboard & Rankings',
      currentRoute: RouteNames.leaderboard,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: NeoCard(
            padding: const EdgeInsets.all(24),
            borderRadius: AppDimensions.radiusLarge,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.emoji_events_rounded, color: AppColors.textPrimary, size: 24),
                    const SizedBox(width: 10),
                    Text(
                      'Leaderboard',
                      style: AppTextStyles.h2.copyWith(fontSize: 22),
                    ),
                    const Spacer(),

                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                        border: Border.all(color: AppColors.border, width: 2),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<LeaderboardTimeframe>(
                          value: lbState.timeframe,
                          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textPrimary),
                          items: [
                            DropdownMenuItem(
                              value: LeaderboardTimeframe.allTime,
                              child: Text('All Time', style: AppTextStyles.button.copyWith(fontSize: 13)),
                            ),
                            DropdownMenuItem(
                              value: LeaderboardTimeframe.monthly,
                              child: Text('Monthly', style: AppTextStyles.button.copyWith(fontSize: 13)),
                            ),
                            DropdownMenuItem(
                              value: LeaderboardTimeframe.weekly,
                              child: Text('Weekly', style: AppTextStyles.button.copyWith(fontSize: 13)),
                            ),
                            DropdownMenuItem(
                              value: LeaderboardTimeframe.daily,
                              child: Text('Daily', style: AppTextStyles.button.copyWith(fontSize: 13)),
                            ),
                          ],
                          onChanged: (tf) {
                            if (tf != null) lbNotifier.setTimeframe(tf);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                Row(
                  children: [
                    _buildLeaderboardTab(
                      label: 'Global',
                      isSelected: lbState.activeTab == LeaderboardTab.global,
                      onTap: () => lbNotifier.setTab(LeaderboardTab.global),
                    ),
                    const SizedBox(width: 8),
                    _buildLeaderboardTab(
                      label: 'College',
                      isSelected: lbState.activeTab == LeaderboardTab.college,
                      onTap: () => lbNotifier.setTab(LeaderboardTab.college),
                    ),
                    const SizedBox(width: 8),
                    _buildLeaderboardTab(
                      label: 'Friends',
                      isSelected: lbState.activeTab == LeaderboardTab.friends,
                      onTap: () => lbNotifier.setTab(LeaderboardTab.friends),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F3ED),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                    border: Border.all(color: AppColors.border, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 44, child: Text('#', style: AppTextStyles.button.copyWith(fontSize: 13))),
                      Expanded(flex: 3, child: Text('Username', style: AppTextStyles.button.copyWith(fontSize: 13))),
                      Expanded(flex: 2, child: Text('Rating', style: AppTextStyles.button.copyWith(fontSize: 13))),
                      Expanded(flex: 2, child: Text('Streak', style: AppTextStyles.button.copyWith(fontSize: 13))),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                Expanded(
                  child: ListView.builder(
                    itemCount: entries.length,
                    itemBuilder: (context, index) {
                      final item = entries[index];
                      return _buildLeaderboardRow(context, item);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLeaderboardTab({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.purple : const Color(0xFFF6F6F0),
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          border: Border.all(color: AppColors.border, width: 1.5),
          boxShadow: isSelected
              ? const [
                  BoxShadow(color: AppColors.shadow, offset: Offset(2, 2), blurRadius: 0),
                ]
              : null,
        ),
        child: Text(
          label,
          style: AppTextStyles.button.copyWith(
            fontSize: 13,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildLeaderboardRow(BuildContext context, LeaderboardEntry entry) {
    final isYou = entry.isCurrentUser;

    Color avatarBg;
    if (entry.rank == 1) {
      avatarBg = AppColors.teal;
    } else if (entry.rank == 2) {
      avatarBg = AppColors.green;
    } else if (entry.rank == 3) {
      avatarBg = AppColors.orange;
    } else {
      avatarBg = AppColors.purple;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isYou ? const Color(0xFFFFF9DB) : AppColors.cardLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
        border: Border.all(
          color: isYou ? AppColors.yellow : AppColors.border,
          width: isYou ? 2.5 : 1.5,
        ),
        boxShadow: isYou
            ? const [
                BoxShadow(color: AppColors.shadow, offset: Offset(2, 2), blurRadius: 0),
              ]
            : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            child: Text(
              '${entry.rank}',
              style: AppTextStyles.h3.copyWith(
                fontSize: 16,
                color: entry.rank <= 3 ? AppColors.purple : AppColors.textPrimary,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () => context.go(RouteNames.profile),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: avatarBg,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border, width: 1.5),
                    ),
                    child: Center(
                      child: Text(
                        entry.avatarLetter,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            entry.username,
                            style: AppTextStyles.h4.copyWith(
                              fontSize: 14,
                              fontWeight: isYou ? FontWeight.w800 : FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isYou) ...[
                          const SizedBox(width: 6),
                          NeoBadge(
                            text: 'YOU',
                            backgroundColor: AppColors.yellow,
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '${entry.rating}',
              style: AppTextStyles.h3.copyWith(fontSize: 15),
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                const Icon(Icons.local_fire_department_rounded, color: AppColors.orange, size: 20),
                const SizedBox(width: 4),
                Text(
                  '${entry.streak}',
                  style: AppTextStyles.h3.copyWith(fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
