import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';

class NeoCard extends StatefulWidget {
  final Widget child;
  final Color backgroundColor;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final Offset shadowOffset;
  final Color shadowColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final bool animateOnHover;
  final double? width;
  final double? height;

  const NeoCard({
    super.key,
    required this.child,
    this.backgroundColor = AppColors.cardLight,
    this.borderColor = AppColors.border,
    this.borderWidth = AppDimensions.borderWidth,
    this.borderRadius = AppDimensions.radiusMedium,
    this.shadowOffset = AppDimensions.shadowOffsetMedium,
    this.shadowColor = AppColors.shadow,
    this.padding = const EdgeInsets.all(AppDimensions.space16),
    this.margin,
    this.onTap,
    this.animateOnHover = true,
    this.width,
    this.height,
  });

  @override
  State<NeoCard> createState() => _NeoCardState();
}

class _NeoCardState extends State<NeoCard> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final effectiveOffset = _isPressed
        ? const Offset(1, 1)
        : (_isHovered && widget.animateOnHover && widget.onTap != null)
            ? widget.shadowOffset + const Offset(1, 1)
            : widget.shadowOffset;

    final cardContent = AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeInOut,
      width: widget.width,
      height: widget.height,
      margin: widget.margin,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: widget.borderColor,
          width: widget.borderWidth,
        ),
        boxShadow: effectiveOffset == Offset.zero
            ? null
            : [
                BoxShadow(
                  color: widget.shadowColor,
                  offset: effectiveOffset,
                  blurRadius: 0,
                ),
              ],
      ),
      child: widget.child,
    );

    if (widget.onTap == null) {
      return cardContent;
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onTap,
        child: cardContent,
      ),
    );
  }
}
