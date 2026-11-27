import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/context_extensions.dart';
import '../misc/hover_builder.dart';

enum AppButtonVariant { primary, outline }

/// Reusable call-to-action button.
///  - `AppButton.primary` → gradient filled
///  - `AppButton.outline` → bordered
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.expand = false,
  });

  const AppButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = false,
  }) : variant = AppButtonVariant.primary;

  const AppButton.outline({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = false,
  }) : variant = AppButtonVariant.outline;

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool expand;

  bool get _isPrimary => variant == AppButtonVariant.primary;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final enabled = onPressed != null && !isLoading;
    final foreground = _isPrimary ? MyColors.white : colors.textPrimary;

    return HoverBuilder(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: ASizes.animFast,
          transform: Matrix4.translationValues(
            0,
            hovered && enabled ? -2 : 0,
            0,
          ),
          decoration: BoxDecoration(
            gradient: _isPrimary ? MyColors.brandGradient : null,
            color: _isPrimary
                ? null
                : (hovered ? colors.card : MyColors.transparent),
            borderRadius: BorderRadius.circular(ASizes.buttonRadius),
            border: _isPrimary
                ? null
                : Border.all(
                    color: hovered ? MyColors.primary : colors.border,
                    width: 1.4,
                  ),
            boxShadow: _isPrimary && enabled
                ? [
                    BoxShadow(
                      color: MyColors.primary.withValues(
                        alpha: hovered ? 0.45 : 0.25,
                      ),
                      blurRadius: hovered ? 26 : 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: MyColors.transparent,
            child: InkWell(
              onTap: enabled ? onPressed : null,
              borderRadius: BorderRadius.circular(ASizes.buttonRadius),
              child: Opacity(
                opacity: enabled || isLoading ? 1 : 0.5,
                child: Container(
                  height: ASizes.buttonHeight,
                  width: expand ? double.infinity : null,
                  padding: const EdgeInsets.symmetric(horizontal: ASizes.lg),
                  child: Row(
                    mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (isLoading)
                        SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: foreground,
                          ),
                        )
                      else if (icon != null)
                        Icon(icon, size: ASizes.iconSm + 2, color: foreground),
                      if (isLoading || icon != null)
                        const SizedBox(width: ASizes.sm + 2),
                      Text(
                        label,
                        style: context.text.titleMedium?.copyWith(
                          color: foreground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
