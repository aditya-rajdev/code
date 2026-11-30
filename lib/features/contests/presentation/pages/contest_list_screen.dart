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
import '../../../../shared/models/contest_model.dart';
import '../../../../shared/providers/contest_provider.dart';

class ContestListScreen extends ConsumerWidget {
  const ContestListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredContests = ref.watch(filteredContestsProvider);
    final filterState = ref.watch(contestFilterProvider);

    return AppLayout(
      title: 'Contests',
      currentRoute: RouteNames.contests,
      topbarActions: [
        NeoButton(
          text: '+ Create Contest',
          variant: NeoButtonVariant.primary,
          height: 38,
          onPressed: () => context.go(RouteNames.createContest),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Search & Filters Card matching reference image
          NeoCard(
            padding: const EdgeInsets.all(14),
            borderRadius: AppDimensions.radiusMedium,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Search Input with magnifying glass
                NeoTextField(
                  hintText: 'Search contests...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  onChanged: (val) {
                    ref.read(contestFilterProvider.notifier).setSearchQuery(val);
                  },
                ),
                const SizedBox(height: 12),

                // Category Pills: All, Live, Upcoming, Ongoing, Past matching reference image
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFilterPill(
                      context,
                      ref,
                      label: 'All',
                      isSelected: filterState.category == ContestCategoryFilter.all,
                      category: ContestCategoryFilter.all,
                    ),
                    _buildFilterPill(
                      context,
                      ref,
                      label: 'Live',
                      isSelected: filterState.category == ContestCategoryFilter.live,
                      category: ContestCategoryFilter.live,
                      badgeColor: AppColors.teal,
                    ),
                    _buildFilterPill(
                      context,
                      ref,
                      label: 'Upcoming',
                      isSelected: filterState.category == ContestCategoryFilter.upcoming,
                      category: ContestCategoryFilter.upcoming,
                    ),
                    _buildFilterPill(
                      context,
                      ref,
                      label: 'Ongoing',
                      isSelected: filterState.category == ContestCategoryFilter.ongoing,
                      category: ContestCategoryFilter.ongoing,
                    ),
                    _buildFilterPill(
                      context,
                      ref,
                      label: 'Past',
                      isSelected: filterState.category == ContestCategoryFilter.past,
                      category: ContestCategoryFilter.past,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Contest List
          Expanded(
            child: filteredContests.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.search_off_rounded, size: 48, color: AppColors.textMuted),
                        const SizedBox(height: 12),
                        Text('No contests found matching filter.', style: AppTextStyles.h4),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredContests.length,
                    itemBuilder: (context, index) {
                      final contest = filteredContests[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildContestCard(context, ref, contest),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPill(
    BuildContext context,
    WidgetRef ref, {
    required String label,
    required bool isSelected,
    required ContestCategoryFilter category,
    Color? badgeColor,
  }) {
    return GestureDetector(
      onTap: () {
        ref.read(contestFilterProvider.notifier).setCategory(category);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? (badgeColor ?? AppColors.blue) : AppColors.cardLight,
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          border: Border.all(
            color: AppColors.border,
            width: AppDimensions.borderWidthThin,
          ),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: AppColors.shadow,
                    offset: Offset(1.5, 1.5),
                    blurRadius: 0,
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: AppTextStyles.button.copyWith(
            fontSize: 12,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildContestCard(BuildContext context, WidgetRef ref, ContestModel contest) {
    Color iconBg;
    IconData iconData;
    NeoButtonVariant buttonVariant;
    String buttonText;
    VoidCallback onAction;

    switch (contest.type) {
      case ContestType.global:
        iconBg = AppColors.blue;
        iconData = Icons.public_rounded;
        buttonVariant = contest.isRegistered ? NeoButtonVariant.green : NeoButtonVariant.purple;
        buttonText = contest.isRegistered ? 'Registered ✔' : 'Register';
        onAction = () {
          ref.read(contestListProvider.notifier).toggleRegistration(contest.id);
        };
        break;
      case ContestType.college:
        iconBg = AppColors.teal;
        iconData = Icons.account_balance_rounded;
        buttonVariant = NeoButtonVariant.teal;
        buttonText = 'Join Request';
        onAction = () {
          context.go('/contests/${contest.id}');
        };
        break;
      case ContestType.duel1v1:
        iconBg = AppColors.orange;
        iconData = Icons.sports_kabaddi_rounded;
        buttonVariant = NeoButtonVariant.orange;
        buttonText = 'Create Room';
        onAction = () => context.go(RouteNames.duel1v1);
        break;
      case ContestType.squad2v2:
        iconBg = AppColors.purple;
        iconData = Icons.group_work_rounded;
        buttonVariant = NeoButtonVariant.purple;
        buttonText = 'Create Room';
        onAction = () => context.go(RouteNames.squad2v2);
        break;
      case ContestType.group:
        iconBg = AppColors.yellow;
        iconData = Icons.groups_rounded;
        buttonVariant = NeoButtonVariant.primary;
        buttonText = 'Join Lobby';
        onAction = () => context.go(RouteNames.groupComp);
        break;
      case ContestType.privateRoom:
        iconBg = AppColors.cardLight;
        iconData = Icons.lock_rounded;
        buttonVariant = NeoButtonVariant.dark;
        buttonText = 'Enter PIN';
        onAction = () => context.go('/contests/${contest.id}');
        break;
    }

    return NeoCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      borderRadius: AppDimensions.radiusMedium,
      onTap: () => context.go('/contests/${contest.id}'),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 620;
          final isNarrow = constraints.maxWidth < 420;

          final infoColumn = Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                  border: Border.all(color: AppColors.border, width: 2),
                ),
                child: Icon(iconData, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contest.title,
                      style: AppTextStyles.h4.copyWith(fontSize: 15),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            '${contest.organizer} • ${contest.durationMinutes}m • ${contest.difficulty}',
                            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (contest.status == ContestStatus.live) ...[
                          const SizedBox(width: 6),
                          NeoBadge.live(),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );

          final actionSection = Row(
            mainAxisSize: isMobile ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: isMobile ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
            children: [
              if (isNarrow)
                Expanded(
                  child: NeoButton(
                    text: buttonText,
                    variant: buttonVariant,
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    onPressed: onAction,
                  ),
                )
              else
                NeoButton(
                  text: buttonText,
                  variant: buttonVariant,
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  onPressed: onAction,
                ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    contest.timeToStartFormatted,
                    style: AppTextStyles.button.copyWith(
                      fontSize: 12,
                      color: contest.timeToStartFormatted == 'Starts Now'
                          ? AppColors.teal
                          : AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    '${contest.participantsCount} coders',
                    style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
                  ),
                ],
              ),
            ],
          );

          if (isMobile) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                infoColumn,
                const SizedBox(height: 12),
                actionSection,
              ],
            );
          }

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: infoColumn),
              const SizedBox(width: 16),
              actionSection,
            ],
          );
        },
      ),
    );
  }
}
