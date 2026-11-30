import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/router/route_names.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';

class AppTopbar extends ConsumerWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;

  const AppTopbar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final user = auth.user;
    final themeMode = ref.watch(themeProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isVeryNarrow = constraints.maxWidth < 420;
        final isNarrow = constraints.maxWidth < 560;

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isVeryNarrow ? 8 : 16,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: AppColors.cardLight,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            border: Border.all(
              color: AppColors.border,
              width: AppDimensions.borderWidth,
            ),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                offset: AppDimensions.shadowOffsetSmall,
                blurRadius: 0,
              ),
            ],
          ),
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                SizedBox(width: isVeryNarrow ? 4 : 12),
              ],
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyles.h2.copyWith(
                    fontSize: isVeryNarrow ? 15 : 20,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (actions != null && !isNarrow) ...[
                ...actions!,
                const SizedBox(width: 4),
              ],
              const SizedBox(width: 2),

              // Theme toggle
              IconButton(
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                icon: Icon(
                  themeMode == ThemeMode.light
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  color: AppColors.textPrimary,
                  size: 18,
                ),
                tooltip: 'Toggle Theme',
                onPressed: () => ref.read(themeProvider.notifier).toggleTheme(),
              ),

              // Notification Bell
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.border,
                        width: AppDimensions.borderWidthThin,
                      ),
                    ),
                    child: IconButton(
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                      icon: const Icon(
                        Icons.notifications_none_rounded,
                        size: 18,
                        color: AppColors.textPrimary,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Notifications: Weekly Contest starts in 2 days!'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: isVeryNarrow ? 4 : 10),

              // User Profile Pill matching reference image:
              // Circle avatar with 'A' (purple background) + AdityaRaj + Chevron
              InkWell(
                onTap: () => context.go(RouteNames.profile),
                borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isVeryNarrow ? 4 : 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F6F0),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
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
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: AppColors.purple,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.border,
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            user?.avatarLetter ?? 'A',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ),
                      if (!isVeryNarrow) ...[
                        const SizedBox(width: 6),
                        Text(
                          user?.username ?? 'AdityaRaj',
                          style: AppTextStyles.button.copyWith(fontSize: 12),
                        ),
                        const SizedBox(width: 2),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: AppColors.textPrimary,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
