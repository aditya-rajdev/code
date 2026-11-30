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
import '../../../../shared/providers/competition_provider.dart';

class GroupCompScreen extends ConsumerWidget {
  const GroupCompScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(groupCompProvider);

    return AppLayout(
      title: 'Group Room Arena (Individual Ranking)',
      currentRoute: RouteNames.groupComp,
      topbarActions: [
        NeoBadge(text: group.roomCode, backgroundColor: AppColors.yellow),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7F0),
            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
            border: Border.all(color: AppColors.border, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.timer_outlined, size: 16),
              const SizedBox(width: 4),
              Text(group.formattedTime, style: AppTextStyles.button.copyWith(fontSize: 12)),
            ],
          ),
        ),
      ],
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Explanatory Banner
            NeoCard(
              backgroundColor: AppColors.yellow,
              padding: const EdgeInsets.all(18),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 600;

                  final textContent = Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.groups_rounded, size: 28, color: AppColors.textPrimary),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Group Competition Mode — Individual Ranking', style: AppTextStyles.h3.copyWith(fontSize: 16)),
                            const SizedBox(height: 2),
                            Text(
                              '${group.participants.length} contestants in room ${group.roomCode}. All coders solve identical problem sets individually. Winner crowned by maximum test-case score and earliest accepted timestamp.',
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );

                  final ideButton = NeoButton(
                    text: 'Enter Coding IDE →',
                    variant: NeoButtonVariant.dark,
                    height: 40,
                    isFullWidth: isMobile,
                    onPressed: () => context.go(RouteNames.ide),
                  );

                  if (isMobile) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        textContent,
                        const SizedBox(height: 14),
                        ideButton,
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: textContent),
                      const SizedBox(width: 16),
                      ideButton,
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Live Individual Standings Table
            NeoCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Live Room Standings',
                          style: AppTextStyles.h2.copyWith(fontSize: 18),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      NeoBadge.live(),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Scrollable Standings Table on narrow viewports
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 480),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Table Header
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F0EB),
                              borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                              border: Border.all(color: AppColors.border, width: 1.5),
                            ),
                            child: Row(
                              children: [
                                SizedBox(width: 40, child: Text('#', style: AppTextStyles.button.copyWith(fontSize: 12))),
                                SizedBox(width: 160, child: Text('Contestant', style: AppTextStyles.button.copyWith(fontSize: 12))),
                                SizedBox(width: 80, child: Text('Solved', style: AppTextStyles.button.copyWith(fontSize: 12))),
                                SizedBox(width: 90, child: Text('Score', style: AppTextStyles.button.copyWith(fontSize: 12))),
                                SizedBox(width: 80, child: Text('Last Sub', style: AppTextStyles.button.copyWith(fontSize: 12))),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Contestants List
                          ...group.participants.map((p) {
                            final isYou = p.isYou;
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: isYou ? AppColors.yellow.withValues(alpha: 0.25) : AppColors.cardLight,
                                borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                                border: Border.all(
                                  color: isYou ? AppColors.purple : AppColors.border,
                                  width: isYou ? 2 : 1.5,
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
                                    width: 40,
                                    child: Text(
                                      '${p.rank}',
                                      style: AppTextStyles.h4.copyWith(
                                        color: p.rank == 1 ? AppColors.orange : AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 160,
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 28,
                                          height: 28,
                                          decoration: BoxDecoration(
                                            color: isYou ? AppColors.purple : const Color(0xFF5C6370),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Center(
                                            child: Text(
                                              p.avatarLetter,
                                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            p.username,
                                            style: AppTextStyles.button.copyWith(
                                              fontSize: 13,
                                              fontWeight: isYou ? FontWeight.bold : FontWeight.w600,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 80,
                                    child: Text('${p.problemsSolved} / 3', style: AppTextStyles.bodyMedium),
                                  ),
                                  SizedBox(
                                    width: 90,
                                    child: Text('${p.score} Pts', style: AppTextStyles.h4.copyWith(color: AppColors.purple)),
                                  ),
                                  SizedBox(
                                    width: 80,
                                    child: Text(p.lastSubmissionTime, style: AppTextStyles.bodySmall),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
