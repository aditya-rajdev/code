import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/providers/auth_provider.dart';

class StreakCalendarScreen extends ConsumerStatefulWidget {
  const StreakCalendarScreen({super.key});

  @override
  ConsumerState<StreakCalendarScreen> createState() => _StreakCalendarScreenState();
}

class _StreakCalendarScreenState extends ConsumerState<StreakCalendarScreen> {
  DateTime _currentMonth = DateTime(2026, 11, 1);

  void _previousMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 1);
    });
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  int _getActivityLevel(DateTime date) {
    final day = date.day;
    if (day == 28) return 5;
    if (day % 7 == 0) return 0;
    if (day % 5 == 0) return 4;
    if (day % 3 == 0) return 3;
    if (day % 2 == 0) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final user = auth.user;

    final daysInMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
    final firstWeekday = DateTime(_currentMonth.year, _currentMonth.month, 1).weekday % 7;

    return AppLayout(
      title: 'Coding Streak Calendar',
      currentRoute: RouteNames.calendar,
      child: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 650;

                final calendarGrid = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left_rounded),
                          onPressed: _previousMonth,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${_getMonthName(_currentMonth.month)} ${_currentMonth.year}',
                          style: AppTextStyles.h2.copyWith(fontSize: 18),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.chevron_right_rounded),
                          onPressed: _nextMonth,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Row(
                      children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'].map((d) {
                        return Expanded(
                          child: Center(
                            child: Text(
                              d,
                              style: AppTextStyles.button.copyWith(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),

                    _buildDaysGrid(firstWeekday, daysInMonth),
                  ],
                );

                final rightStatsCard = NeoCard(
                  backgroundColor: const Color(0xFFFFF9E6),
                  borderColor: AppColors.border,
                  padding: const EdgeInsets.all(20),
                  borderRadius: AppDimensions.radiusMedium,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.orange.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.border, width: 2),
                        ),
                        child: const Icon(Icons.local_fire_department_rounded, size: 48, color: AppColors.orange),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${user?.streak ?? 14}',
                        style: AppTextStyles.h1.copyWith(fontSize: 36, color: AppColors.orange),
                      ),
                      Text(
                        'Day Streak',
                        style: AppTextStyles.h3.copyWith(fontSize: 16),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'On Fire! Keep going! 🔥',
                        style: AppTextStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 12),

                      _buildMetricRow('Longest Streak', '${user?.longestStreak ?? 28} Days'),
                      const SizedBox(height: 8),
                      _buildMetricRow('Active Days', '${user?.totalActiveDays ?? 94} Days'),
                      const SizedBox(height: 8),
                      _buildMetricRow('Problems Solved', '${user?.problemsSolved ?? 142} Total'),
                    ],
                  ),
                );

                return NeoCard(
                  padding: EdgeInsets.all(isMobile ? 14 : 24),
                  borderRadius: AppDimensions.radiusLarge,
                  child: isMobile
                      ? Column(
                          children: [
                            calendarGrid,
                            const SizedBox(height: 24),
                            rightStatsCard,
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 65, child: calendarGrid),
                            const SizedBox(width: 24),
                            Expanded(flex: 35, child: rightStatsCard),
                          ],
                        ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDaysGrid(int firstWeekday, int daysInMonth) {
    final totalCells = firstWeekday + daysInMonth;
    final rowCount = (totalCells / 7).ceil();

    return Column(
      children: List.generate(rowCount, (rowIndex) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: List.generate(7, (colIndex) {
              final cellIndex = rowIndex * 7 + colIndex;
              final dayNumber = cellIndex - firstWeekday + 1;

              if (cellIndex < firstWeekday || dayNumber > daysInMonth) {
                return const Expanded(child: SizedBox());
              }

              final date = DateTime(_currentMonth.year, _currentMonth.month, dayNumber);
              final activityLevel = _getActivityLevel(date);
              final isToday = dayNumber == 28;

              return Expanded(
                child: Center(
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: isToday
                          ? AppColors.blue
                          : activityLevel > 0
                              ? AppColors.yellow.withValues(alpha: (0.2 + (activityLevel * 0.18)).clamp(0.2, 1.0))
                              : const Color(0xFFF5F5ED),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isToday ? AppColors.border : Colors.grey.shade400,
                        width: isToday ? 2.5 : 1,
                      ),
                      boxShadow: isToday
                          ? const [
                              BoxShadow(color: AppColors.shadow, offset: Offset(2, 2), blurRadius: 0),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: activityLevel > 2 && !isToday
                          ? const Icon(Icons.local_fire_department_rounded, size: 16, color: AppColors.orange)
                          : Text(
                              '$dayNumber',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isToday ? FontWeight.bold : FontWeight.w600,
                                color: isToday ? Colors.white : AppColors.textPrimary,
                              ),
                            ),
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      }),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),
        Text(value, style: AppTextStyles.button.copyWith(fontSize: 12)),
      ],
    );
  }
}
