import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.italicWord,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    this.light = false,
  });

  final String title;
  final String? italicWord;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final titleColor = light ? AppColors.background : AppColors.textPrimary;
    final accent = light ? const Color(0xFFE9D9AE) : AppColors.primary;
    final subColor =
        light ? const Color(0xFFE6DDD0) : AppColors.textSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: AppTextStyles.headlineMedium.copyWith(color: titleColor),
                  children: [
                    TextSpan(text: title),
                    if (italicWord != null) ...[
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: italicWord,
                        style: AppTextStyles.headlineMedium.copyWith(
                          color: accent,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (actionLabel != null && onAction != null)
              TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  minimumSize: const Size(0, 36),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(actionLabel!, style: TextStyle(color: accent)),
                    const SizedBox(width: 4),
                    Icon(Icons.arrow_forward_rounded, size: 16, color: accent),
                  ],
                ),
              ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(subtitle!, style: AppTextStyles.bodyMedium.copyWith(color: subColor)),
        ],
      ],
    );
  }
}
