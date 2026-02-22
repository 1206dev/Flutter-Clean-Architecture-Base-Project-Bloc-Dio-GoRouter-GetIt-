import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

enum AppButtonVariant { filled, outlined, text }
enum AppButtonSize { small, medium, large }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = AppButtonVariant.filled,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
  });

  final String text;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final disabled = isDisabled || isLoading;

    return SizedBox(
      width: width,
      height: _height,
      child: switch (variant) {
        AppButtonVariant.filled => ElevatedButton(
            onPressed: disabled ? null : onPressed,
            style: ElevatedButton.styleFrom(
              padding: _padding,
            ),
            child: _buildChild(),
          ),
        AppButtonVariant.outlined => OutlinedButton(
            onPressed: disabled ? null : onPressed,
            style: OutlinedButton.styleFrom(
              padding: _padding,
            ),
            child: _buildChild(),
          ),
        AppButtonVariant.text => TextButton(
            onPressed: disabled ? null : onPressed,
            style: TextButton.styleFrom(
              padding: _padding,
            ),
            child: _buildChild(),
          ),
      },
    );
  }

  Widget _buildChild() {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: variant == AppButtonVariant.filled
              ? AppColors.white
              : AppColors.primary,
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text(text, style: _textStyle),
        ],
      );
    }

    return Text(text, style: _textStyle);
  }

  double get _height => switch (size) {
        AppButtonSize.small => 36,
        AppButtonSize.medium => 44,
        AppButtonSize.large => 52,
      };

  EdgeInsets get _padding => switch (size) {
        AppButtonSize.small => const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        AppButtonSize.medium => const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        AppButtonSize.large => const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
      };

  TextStyle get _textStyle => switch (size) {
        AppButtonSize.small => AppTextStyles.labelSmall,
        AppButtonSize.medium => AppTextStyles.button,
        AppButtonSize.large => AppTextStyles.labelLarge,
      };
}
