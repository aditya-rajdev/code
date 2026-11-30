import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';

enum NeoButtonVariant {
  primary, // Yellow
  purple,
  teal,
  green,
  orange,
  dark,
  light,
  outline,
}

class NeoButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final NeoButtonVariant variant;
  final Widget? icon;
  final Widget? trailingIcon;
  final bool isLoading;
  final bool isFullWidth;
  final double? width;
  final double height;
  final double borderRadius;
  final Color? customColor;
  final Color? customTextColor;
  final EdgeInsetsGeometry padding;
  final TextStyle? textStyle;

  const NeoButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = NeoButtonVariant.primary,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.width,
    this.height = 42.0,
    this.borderRadius = AppDimensions.radiusMedium,
    this.customColor,
    this.customTextColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
    this.textStyle,
  });

  @override
  State<NeoButton> createState() => _NeoButtonState();
}

class _NeoButtonState extends State<NeoButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  Color _getBackgroundColor() {
    if (widget.customColor != null) return widget.customColor!;
    switch (widget.variant) {
      case NeoButtonVariant.primary:
        return AppColors.yellow;
      case NeoButtonVariant.purple:
        return AppColors.purple;
      case NeoButtonVariant.teal:
        return AppColors.teal;
      case NeoButtonVariant.green:
        return AppColors.green;
      case NeoButtonVariant.orange:
        return AppColors.orange;
      case NeoButtonVariant.dark:
        return AppColors.border;
      case NeoButtonVariant.light:
        return AppColors.cardLight;
      case NeoButtonVariant.outline:
        return Colors.transparent;
    }
  }

  Color _getTextColor() {
    if (widget.customTextColor != null) return widget.customTextColor!;
    switch (widget.variant) {
      case NeoButtonVariant.primary:
      case NeoButtonVariant.teal:
      case NeoButtonVariant.light:
        return AppColors.textPrimary;
      case NeoButtonVariant.purple:
      case NeoButtonVariant.dark:
      case NeoButtonVariant.orange:
      case NeoButtonVariant.green:
        return Colors.white;
      case NeoButtonVariant.outline:
        return AppColors.textPrimary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onPressed != null && !widget.isLoading;
    final bgColor = isEnabled ? _getBackgroundColor() : Colors.grey.shade300;
    final textColor = isEnabled ? _getTextColor() : Colors.grey.shade600;

    final offset = _isPressed
        ? const Offset(1, 1)
        : (_isHovered && isEnabled)
            ? const Offset(3, 3)
            : const Offset(2, 2);

    return MouseRegion(
      cursor: isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => isEnabled ? setState(() => _isHovered = true) : null,
      onExit: (_) => isEnabled ? setState(() => _isHovered = false) : null,
      child: GestureDetector(
        onTapDown: (_) => isEnabled ? setState(() => _isPressed = true) : null,
        onTapUp: (_) => isEnabled ? setState(() => _isPressed = false) : null,
        onTapCancel: () => isEnabled ? setState(() => _isPressed = false) : null,
        onTap: isEnabled ? widget.onPressed : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          width: widget.isFullWidth ? double.infinity : widget.width,
          height: widget.height,
          padding: widget.padding,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: AppColors.border,
              width: AppDimensions.borderWidth,
            ),
            boxShadow: isEnabled
                ? [
                    BoxShadow(
                      color: AppColors.shadow,
                      offset: offset,
                      blurRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: widget.isFullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (widget.isLoading) ...[
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(textColor),
                  ),
                ),
                const SizedBox(width: 8),
              ] else if (widget.icon != null) ...[
                widget.icon!,
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.text,
                  style: (widget.textStyle ?? AppTextStyles.button).copyWith(
                    color: textColor,
                    height: 1.25,
                    leadingDistribution: TextLeadingDistribution.even,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              if (widget.trailingIcon != null && !widget.isLoading) ...[
                const SizedBox(width: 8),
                widget.trailingIcon!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
