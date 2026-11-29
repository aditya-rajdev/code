import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';

class NeoBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;
  final Widget? icon;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final bool hasShadow;

  const NeoBadge({
    super.key,
    required this.text,
    this.backgroundColor = AppColors.yellow,
    this.textColor = AppColors.textPrimary,
    this.borderColor = AppColors.border,
    this.icon,
    this.borderRadius = AppDimensions.radiusPill,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    this.hasShadow = false,
  });

  factory NeoBadge.easy() => const NeoBadge(
        text: 'Easy',
        backgroundColor: AppColors.green,
        textColor: Colors.white,
      );

  factory NeoBadge.medium() => const NeoBadge(
        text: 'Medium',
        backgroundColor: AppColors.yellow,
        textColor: AppColors.textPrimary,
      );

  factory NeoBadge.hard() => const NeoBadge(
        text: 'Hard',
        backgroundColor: AppColors.red,
        textColor: Colors.white,
      );

  factory NeoBadge.live() => const NeoBadge(
        text: 'LIVE',
        backgroundColor: AppColors.teal,
        textColor: AppColors.textPrimary,
        icon: Icon(Icons.circle, size: 8, color: Colors.red),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor,
          width: AppDimensions.borderWidthThin,
        ),
        boxShadow: hasShadow
            ? const [
                BoxShadow(
                  color: AppColors.shadow,
                  offset: Offset(1.5, 1.5),
                  blurRadius: 0,
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (icon != null) ...[
            icon!,
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: AppTextStyles.badge.copyWith(
              color: textColor,
              fontSize: 11,
              height: 1.25,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
        ],
      ),
    );
  }
}
