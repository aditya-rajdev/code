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
import '../../../../shared/models/competition_models.dart';
import '../../../../shared/providers/competition_provider.dart';

class Squad2v2Screen extends ConsumerWidget {
  const Squad2v2Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final squad = ref.watch(squadProvider);

    return AppLayout(
      title: '2v2 Squad Battle',
      currentRoute: RouteNames.squad2v2,
      topbarActions: [
        NeoBadge(text: squad.roomCode, backgroundColor: AppColors.yellow),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7F0),
            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: Row(
            children: [
              const Icon(Icons.timer_outlined, size: 16),
              const SizedBox(width: 4),
              Text(squad.formattedTime, style: AppTextStyles.button.copyWith(fontSize: 12)),
            ],
          ),
        ),
      ],
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Team Comparison Header
            NeoCard(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  // Team A Card
                  Expanded(
                    child: _buildTeamBanner(
                      team: squad.teamA,
                      color: AppColors.yellow,
                      isLeading: squad.teamA.totalScore >= squad.teamB.totalScore,
                    ),
                  ),

                  // VS Pill
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                      ),
                      child: const Text(
                        'VS',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20),
                      ),
                    ),
                  ),

                  // Team B Card
                  Expanded(
                    child: _buildTeamBanner(
                      team: squad.teamB,
                      color: AppColors.purple,
                      isLeading: squad.teamB.totalScore > squad.teamA.totalScore,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Live Match Workspace CTA & Problem selection
            NeoCard(
              padding: const EdgeInsets.all(16),
              backgroundColor: const Color(0xFFF6F6EE),
              child: Row(
                children: [
                  const Icon(Icons.code_rounded, size: 24, color: AppColors.purple),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Squad Objective: Solve 2 Distributed Problems', style: AppTextStyles.h4),
                        Text(
                          'Teammates collaborate in parallel. Total team points determine the victorious squad.',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  NeoButton(
                    text: 'Jump into Editor →',
                    variant: NeoButtonVariant.primary,
                    height: 40,
                    onPressed: () => context.go(RouteNames.ide),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Individual Submissions and Player Breakdowns
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildTeamRoster(squad.teamA, AppColors.yellow)),
                const SizedBox(width: 16),
                Expanded(child: _buildTeamRoster(squad.teamB, AppColors.purple)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamBanner({
    required SquadTeam team,
    required Color color,
    required bool isLeading,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: AppColors.border, width: 2),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(team.tag, style: AppTextStyles.button.copyWith(color: AppColors.textSecondary, fontSize: 11)),
              if (isLeading)
                NeoBadge(text: 'LEADING', backgroundColor: AppColors.green, textColor: Colors.white),
            ],
          ),
          const SizedBox(height: 6),
          Text(team.teamName, style: AppTextStyles.h2.copyWith(fontSize: 20)),
          const SizedBox(height: 4),
          Text('${team.totalScore} Pts', style: AppTextStyles.h1.copyWith(fontSize: 28, color: AppColors.purple)),
        ],
      ),
    );
  }

  Widget _buildTeamRoster(SquadTeam team, Color color) {
    return NeoCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text('${team.teamName} Lineup', style: AppTextStyles.h3.copyWith(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 12),
          ...team.players.map((player) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF9F9F4),
                borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                border: Border.all(color: AppColors.border, width: 1.5),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.purple,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border, width: 1.5),
                    ),
                    child: Center(
                      child: Text(
                        player.avatarLetter,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(player.username, style: AppTextStyles.button.copyWith(fontSize: 13)),
                        Text('Rating: ${player.rating}', style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
                      ],
                    ),
                  ),
                  Text('${player.score} Pts', style: AppTextStyles.h3.copyWith(fontSize: 15)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
