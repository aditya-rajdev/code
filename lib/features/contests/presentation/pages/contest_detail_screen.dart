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
import '../../../../shared/providers/contest_provider.dart';

class ContestDetailScreen extends ConsumerWidget {
  final String contestId;

  const ContestDetailScreen({super.key, required this.contestId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contests = ref.watch(contestListProvider);
    final contest = contests.firstWhere(
      (c) => c.id == contestId,
      orElse: () => contests.first,
    );

    return AppLayout(
      title: 'Contest Details',
      currentRoute: RouteNames.contests,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => context.go(RouteNames.contests),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Overview Card
            NeoCard(
              backgroundColor: AppColors.cardLight,
              padding: const EdgeInsets.all(20),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 560;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          NeoBadge(
                            text: contest.difficulty,
                            backgroundColor: AppColors.yellow,
                          ),
                          if (contest.status == ContestStatus.live) NeoBadge.live(),
                          NeoBadge(
                            text: '${contest.durationMinutes} Minutes',
                            backgroundColor: AppColors.purple,
                            textColor: Colors.white,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(contest.title, style: AppTextStyles.h1.copyWith(fontSize: 24)),
                      const SizedBox(height: 6),
                      Text(
                        'Organized by ${contest.organizer} • Starts: ${contest.timeToStartFormatted} • ${contest.participantsCount} coders registered',
                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 20),
                      if (isMobile) ...[
                        NeoButton(
                          text: contest.isRegistered ? 'Registered (Leave Contest)' : 'Register for Contest',
                          variant: contest.isRegistered ? NeoButtonVariant.light : NeoButtonVariant.primary,
                          height: 44,
                          onPressed: () {
                            ref.read(contestListProvider.notifier).toggleRegistration(contest.id);
                          },
                        ),
                        const SizedBox(height: 10),
                        NeoButton(
                          text: 'Enter Arena Workspace →',
                          variant: NeoButtonVariant.dark,
                          height: 44,
                          onPressed: () => context.go(RouteNames.ide),
                        ),
                      ] else ...[
                        Row(
                          children: [
                            NeoButton(
                              text: contest.isRegistered ? 'Registered (Leave Contest)' : 'Register for Contest',
                              variant: contest.isRegistered ? NeoButtonVariant.light : NeoButtonVariant.primary,
                              height: 44,
                              onPressed: () {
                                ref.read(contestListProvider.notifier).toggleRegistration(contest.id);
                              },
                            ),
                            const SizedBox(width: 12),
                            NeoButton(
                              text: 'Enter Arena Workspace →',
                              variant: NeoButtonVariant.dark,
                              height: 44,
                              onPressed: () => context.go(RouteNames.ide),
                            ),
                          ],
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // CRITICAL SECTION 7: Language Fairness & Scoring Model Banner
            _buildFairnessBanner(),
            const SizedBox(height: 16),

            // Grid: Rules & Eligibility | Schedule & Scoring
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 750;

                final left = Column(
                  children: [
                    _buildSectionCard(
                      title: 'Contest Rules & Conduct',
                      icon: Icons.rule_rounded,
                      content: Text(
                        contest.rules,
                        style: AppTextStyles.bodyMedium.copyWith(height: 1.6),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSectionCard(
                      title: 'Eligibility & Requirements',
                      icon: Icons.verified_user_rounded,
                      content: Text(
                        contest.eligibility,
                        style: AppTextStyles.bodyMedium.copyWith(height: 1.5),
                      ),
                    ),
                  ],
                );

                final right = Column(
                  children: [
                    _buildSectionCard(
                      title: 'Scoring & Tie-Break Rules',
                      icon: Icons.military_tech_rounded,
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contest.scoringSystem,
                            style: AppTextStyles.bodyMedium.copyWith(height: 1.5),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF7F7F0),
                              borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                              border: Border.all(color: AppColors.border, width: 1.5),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Example Score Computation:', style: AppTextStyles.h4.copyWith(fontSize: 13)),
                                const SizedBox(height: 6),
                                Text('• Player A (C++): 5/5 Passed = 500 Pts', style: AppTextStyles.code),
                                Text('• Player B (Java): 5/5 Passed = 500 Pts', style: AppTextStyles.code),
                                const SizedBox(height: 6),
                                Text(
                                  'Tie-breaker: Awarded to earliest server timestamped accepted submission. Zero penalty for language compile times.',
                                  style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildSectionCard(
                      title: 'Supported Programming Languages',
                      icon: Icons.code_rounded,
                      content: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: contest.supportedLanguages.map((lang) {
                          return NeoBadge(
                            text: lang,
                            backgroundColor: AppColors.cardLight,
                            textColor: AppColors.textPrimary,
                          );
                        }).toList(),
                      ),
                    ),
                  ],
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
                    Expanded(child: left),
                    const SizedBox(width: 16),
                    Expanded(child: right),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFairnessBanner() {
    return NeoCard(
      backgroundColor: const Color(0xFFE8F5E9),
      borderColor: AppColors.border,
      padding: const EdgeInsets.all(18),
      borderRadius: AppDimensions.radiusMedium,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.green,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border, width: 2),
            ),
            child: const Icon(Icons.balance_rounded, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CodeArena Language Fairness Guarantee ⚖️',
                  style: AppTextStyles.h3.copyWith(fontSize: 16),
                ),
                const SizedBox(height: 6),
                Text(
                  'A C++ solution and a Java or Python solution have an equal chance to win. Winner determination is strictly based on correctness (passed test cases) and server-recorded accepted submission time. Raw compilation or virtual machine startup latency is calibrated and never counted as a penalty.',
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget content,
  }) {
    return NeoCard(
      padding: const EdgeInsets.all(20),
      borderRadius: AppDimensions.radiusMedium,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: AppColors.textPrimary),
              const SizedBox(width: 8),
              Expanded(child: Text(title, style: AppTextStyles.h3.copyWith(fontSize: 17))),
            ],
          ),
          const SizedBox(height: 14),
          content,
        ],
      ),
    );
  }
}
