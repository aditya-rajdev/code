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
import '../../../../shared/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final user = auth.user;

    return AppLayout(
      title: 'User Profile',
      currentRoute: RouteNames.profile,
      topbarActions: [
        NeoButton(
          text: 'Settings ⚙️',
          variant: NeoButtonVariant.light,
          height: 38,
          onPressed: () => context.go(RouteNames.settings),
        ),
      ],
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Bio Card
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 620;

                final avatarAndInfo = Row(
                  children: [
                    Container(
                      width: isMobile ? 56 : 72,
                      height: isMobile ? 56 : 72,
                      decoration: BoxDecoration(
                        color: AppColors.purple,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border, width: 2.5),
                        boxShadow: const [
                          BoxShadow(color: AppColors.shadow, offset: Offset(3, 3), blurRadius: 0),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          user?.avatarLetter ?? 'A',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isMobile ? 24 : 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: isMobile ? 12 : 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.fullName ?? 'Aditya Raj',
                            style: AppTextStyles.h2.copyWith(fontSize: isMobile ? 18 : 22),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            '@${user?.username ?? "AdityaRaj"}',
                            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.school_rounded, size: 16, color: AppColors.textSecondary),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  '${user?.college ?? "IIT Delhi"} • Sem ${user?.semester ?? 5}',
                                  style: AppTextStyles.bodySmall,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );

                final statsRow = Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildStatBox('Rating', '${user?.rating ?? 1247}', AppColors.yellow),
                    const SizedBox(width: 12),
                    _buildStatBox('Global', user?.globalRank ?? 'Top 5%', AppColors.blue),
                    const SizedBox(width: 12),
                    _buildStatBox('Streak', '${user?.streak ?? 14} 🔥', AppColors.orange),
                  ],
                );

                return NeoCard(
                  padding: EdgeInsets.all(isMobile ? 14 : 24),
                  child: isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            avatarAndInfo,
                            const SizedBox(height: 16),
                            SingleChildScrollView(scrollDirection: Axis.horizontal, child: statsRow),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: avatarAndInfo),
                            statsRow,
                          ],
                        ),
                );
              },
            ),
            const SizedBox(height: 16),

            // Bio & Details Card
            NeoCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About', style: AppTextStyles.h3.copyWith(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    user?.bio ?? 'Competitive programmer on CodeArena.',
                    style: AppTextStyles.bodyMedium.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 14),

                  // Achievement Badges
                  Text('Achievements & Badges', style: AppTextStyles.h3.copyWith(fontSize: 16)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _buildBadgeCard('🔥 14-Day Streak', 'Maintained continuous practice streak', AppColors.orange),
                      _buildBadgeCard('⚔️ Duel Master', 'Won 40+ 1v1 Arena Matches', AppColors.purple),
                      _buildBadgeCard('🎓 IIT Champion', 'Top 3 in College Contests', AppColors.teal),
                      _buildBadgeCard('⚡ Speed Solver', 'Passed 5/5 cases in < 2 mins', AppColors.yellow),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Recent Competition History
            NeoCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recent Competition History', style: AppTextStyles.h3.copyWith(fontSize: 16)),
                  const SizedBox(height: 12),
                  _buildHistoryRow('1v1 Duel Arena vs CodeMaster', 'Victory (320 - 318)', '+25 Rating', AppColors.green),
                  const Divider(height: 18),
                  _buildHistoryRow('2v2 Squad Battle (Binary Beasts)', 'Victory (580 - 565)', '+32 Rating', AppColors.green),
                  const Divider(height: 18),
                  _buildHistoryRow('CodeArena Global Contest #41', 'Rank #42 / 3950', '+48 Rating', AppColors.purple),
                  const Divider(height: 18),
                  _buildHistoryRow('IIT Tech Fest Mock Qualifier', 'Rank #2 in IIT Delhi', 'Certificate', AppColors.teal),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: AppColors.border, width: 2),
      ),
      child: Column(
        children: [
          Text(value, style: AppTextStyles.h2.copyWith(fontSize: 20)),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildBadgeCard(String title, String desc, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.button.copyWith(fontSize: 13)),
          Text(desc, style: AppTextStyles.bodySmall.copyWith(fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildHistoryRow(String title, String result, String reward, Color rewardColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.h4.copyWith(fontSize: 14),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                result,
                style: AppTextStyles.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        NeoBadge(
          text: reward,
          backgroundColor: rewardColor,
          textColor: rewardColor == AppColors.purple ? Colors.white : AppColors.textPrimary,
        ),
      ],
    );
  }
}
