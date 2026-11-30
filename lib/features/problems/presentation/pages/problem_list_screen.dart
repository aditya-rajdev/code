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
import '../../../../core/widgets/neo_text_field.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/models/problem_model.dart';
import '../../../../shared/providers/problem_provider.dart';

class ProblemListScreen extends ConsumerWidget {
  const ProblemListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredProblems = ref.watch(filteredProblemsProvider);
    final filter = ref.watch(problemFilterProvider);
    final filterNotifier = ref.read(problemFilterProvider.notifier);

    // Sync URL category query parameter
    String? categoryParam;
    try {
      categoryParam = GoRouterState.of(context).uri.queryParameters['category'];
    } catch (_) {
      categoryParam = null;
    }
    if (categoryParam != filter.category) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        filterNotifier.setCategory(categoryParam);
      });
    }

    final activeCategory = categoryParam ?? filter.category;
    final currentProblemsRoute = (activeCategory != null && activeCategory.isNotEmpty)
        ? '${RouteNames.problems}?category=$activeCategory'
        : RouteNames.problems;

    return AppLayout(
      title: activeCategory != null && activeCategory.isNotEmpty
          ? 'Practice Problems ($activeCategory)'
          : 'Practice Problems',
      currentRoute: currentProblemsRoute,
      topbarActions: [
        NeoButton(
          text: '+ Create Problem',
          variant: NeoButtonVariant.primary,
          height: 38,
          onPressed: () => context.go(RouteNames.createProblem),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Filter & Search bar
          NeoCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: NeoTextField(
                        hintText: 'Search problems by title, tags or concepts...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        onChanged: (val) => filterNotifier.setSearchQuery(val),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildDifficultyChip(
                              label: 'All Difficulties',
                              isSelected: filter.difficulty == null,
                              onTap: () => filterNotifier.setDifficulty(null),
                            ),
                            const SizedBox(width: 8),
                            _buildDifficultyChip(
                              label: 'Easy',
                              isSelected: filter.difficulty == ProblemDifficulty.easy,
                              color: AppColors.green,
                              onTap: () => filterNotifier.setDifficulty(ProblemDifficulty.easy),
                            ),
                            const SizedBox(width: 8),
                            _buildDifficultyChip(
                              label: 'Medium',
                              isSelected: filter.difficulty == ProblemDifficulty.medium,
                              color: AppColors.yellow,
                              onTap: () => filterNotifier.setDifficulty(ProblemDifficulty.medium),
                            ),
                            const SizedBox(width: 8),
                            _buildDifficultyChip(
                              label: 'Hard',
                              isSelected: filter.difficulty == ProblemDifficulty.hard,
                              color: AppColors.red,
                              textColor: Colors.white,
                              onTap: () => filterNotifier.setDifficulty(ProblemDifficulty.hard),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if (filter.category != null && filter.category!.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'Filtered Track: ',
                        style: AppTextStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 6),
                      InkWell(
                        onTap: () {
                          filterNotifier.setCategory(null);
                          context.go(RouteNames.problems);
                        },
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.yellow,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: AppColors.border, width: 1.5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                filter.category!,
                                style: AppTextStyles.badge.copyWith(color: AppColors.textPrimary),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.close_rounded, size: 14, color: AppColors.textPrimary),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Problem Cards Table / List
          Expanded(
            child: ListView.builder(
              itemCount: filteredProblems.length,
              itemBuilder: (context, index) {
                final problem = filteredProblems[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: LayoutBuilder(
                    builder: (context, cardConstraints) {
                      final isMobileCard = cardConstraints.maxWidth < 640;

                      if (isMobileCard) {
                        return NeoCard(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          onTap: () => context.go(RouteNames.ide),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    problem.isSolved ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                                    color: problem.isSolved ? AppColors.green : Colors.grey,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      '${problem.code}. ${problem.title}',
                                      style: AppTextStyles.h4.copyWith(fontSize: 14),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  NeoBadge(
                                    text: problem.difficulty.name.toUpperCase(),
                                    backgroundColor: problem.difficulty == ProblemDifficulty.easy
                                        ? AppColors.green
                                        : problem.difficulty == ProblemDifficulty.medium
                                            ? AppColors.yellow
                                            : AppColors.red,
                                    textColor: problem.difficulty == ProblemDifficulty.medium
                                        ? AppColors.textPrimary
                                        : Colors.white,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                children: problem.tags.map((t) {
                                  return NeoBadge(
                                    text: t,
                                    backgroundColor: const Color(0xFFF2F2EB),
                                    textColor: AppColors.textSecondary,
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${problem.acceptanceRate}% • ${problem.points} Pts',
                                      style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  NeoButton(
                                    text: 'Solve →',
                                    variant: NeoButtonVariant.primary,
                                    height: 32,
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    onPressed: () => context.go(RouteNames.ide),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }

                      return NeoCard(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                        onTap: () => context.go(RouteNames.ide),
                        child: Row(
                          children: [
                            // Status icon
                            Icon(
                              problem.isSolved ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                              color: problem.isSolved ? AppColors.green : Colors.grey,
                              size: 22,
                            ),
                            const SizedBox(width: 14),

                            // Title & Tags
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${problem.code}. ${problem.title}',
                                    style: AppTextStyles.h4.copyWith(fontSize: 15),
                                  ),
                                  const SizedBox(height: 4),
                                  Wrap(
                                    spacing: 6,
                                    children: problem.tags.map((t) {
                                      return NeoBadge(
                                        text: t,
                                        backgroundColor: const Color(0xFFF2F2EB),
                                        textColor: AppColors.textSecondary,
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),

                            // Acceptance Rate
                            Text(
                              '${problem.acceptanceRate}% Acceptance',
                              style: AppTextStyles.bodySmall,
                            ),
                            const SizedBox(width: 20),

                            // Difficulty
                            NeoBadge(
                              text: problem.difficulty.name.toUpperCase(),
                              backgroundColor: problem.difficulty == ProblemDifficulty.easy
                                  ? AppColors.green
                                  : problem.difficulty == ProblemDifficulty.medium
                                      ? AppColors.yellow
                                      : AppColors.red,
                              textColor: problem.difficulty == ProblemDifficulty.medium
                                  ? AppColors.textPrimary
                                  : Colors.white,
                            ),
                            const SizedBox(width: 16),

                            // Points
                            Text(
                              '${problem.points} Pts',
                              style: AppTextStyles.button.copyWith(color: AppColors.purple),
                            ),
                            const SizedBox(width: 16),

                            NeoButton(
                              text: 'Solve →',
                              variant: NeoButtonVariant.primary,
                              height: 36,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              onPressed: () => context.go(RouteNames.ide),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultyChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    Color? color,
    Color textColor = AppColors.textPrimary,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? (color ?? AppColors.purple) : const Color(0xFFF7F7F0),
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          border: Border.all(color: AppColors.border, width: 1.5),
          boxShadow: isSelected
              ? const [
                  BoxShadow(color: AppColors.shadow, offset: Offset(1.5, 1.5), blurRadius: 0),
                ]
              : null,
        ),
        child: Text(
          label,
          style: AppTextStyles.button.copyWith(
            fontSize: 11,
            color: isSelected ? (color != null ? textColor : Colors.white) : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
