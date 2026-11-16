import 'package:flutter/material.dart';
import 'package:wedding/core/responsive/responsive.dart';
import 'package:wedding/core/theme/app_palette.dart';

enum AppButtonType { filled, outlined, text }

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.filled,
    this.icon,
    this.isLoading = false,
    this.expanded = true,
    this.color,
  });

  final String label;
  final VoidCallback? onPressed; // null = disabled
  final AppButtonType type;
  final IconData? icon;
  final bool isLoading;
  final bool expanded; // full width or fit content
  final Color? color; // optional override

  @override
  Widget build(BuildContext context) {
    final p = context.c;
    final height =
        context.responsive(mobile: 48.0, tablet: 52.0, desktop: 56.0);

    final Color fg = switch (type) {
      AppButtonType.filled => p.onPrimary,
      AppButtonType.outlined => color ?? p.primary,
      AppButtonType.text => color ?? p.link,
    };

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    final minSize = Size(expanded ? double.infinity : 0, height);
    const padding = EdgeInsets.symmetric(horizontal: 24);

    final content = _Content(
      label: label,
      icon: icon,
      isLoading: isLoading,
      color: fg,
    );

    // While loading, keep the normal look but ignore taps.
    final VoidCallback? callback = isLoading ? () {} : onPressed;

    switch (type) {
      case AppButtonType.filled:
        return ElevatedButton(
          onPressed: callback,
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? p.primary,
            foregroundColor: fg,
            disabledBackgroundColor: p.surfaceAlt,
            disabledForegroundColor: p.textHint,
            minimumSize: minSize,
            padding: padding,
            shape: shape,
            elevation: 0,
          ),
          child: content,
        );
      case AppButtonType.outlined:
        return OutlinedButton(
          onPressed: callback,
          style: OutlinedButton.styleFrom(
            foregroundColor: fg,
            disabledForegroundColor: p.textHint,
            side: BorderSide(
              color: onPressed == null && !isLoading ? p.border : fg,
            ),
            minimumSize: minSize,
            padding: padding,
            shape: shape,
          ),
          child: content,
        );
      case AppButtonType.text:
        return TextButton(
          onPressed: callback,
          style: TextButton.styleFrom(
            foregroundColor: fg,
            disabledForegroundColor: p.textHint,
            minimumSize: minSize,
            padding: padding,
            shape: shape,
          ),
          child: content,
        );
    }
  }
}

class _Content extends StatelessWidget {
  const _Content({
    required this.label,
    required this.icon,
    required this.isLoading,
    required this.color,
  });

  final String label;
  final IconData? icon;
  final bool isLoading;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2, color: color),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 20),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 16,
                  color: color,
                ),
          ),
        ),
      ],
    );
  }
}
