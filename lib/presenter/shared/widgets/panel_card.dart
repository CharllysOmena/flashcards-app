import 'package:flutter/material.dart';

import '../colors.dart';
import '../themes.dart';

class PanelCard extends StatelessWidget {
  const PanelCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.accentColor,
    this.onTap,
    this.minHeight = 0,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? accentColor;
  final VoidCallback? onTap;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final accent = accentColor;
    return Material(
      color: AppColors.panel,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: const BorderSide(color: AppColors.line),
      ),
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(minHeight: minHeight),
              child: Padding(padding: padding, child: child),
            ),
            if (accent != null)
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 3,
                child: ColoredBox(color: accent),
              ),
          ],
        ),
      ),
    );
  }
}

class IconBlock extends StatelessWidget {
  const IconBlock({
    super.key,
    required this.icon,
    this.backgroundColor = AppColors.chipOff,
    this.foregroundColor = AppColors.inkSoft,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.block),
      ),
      child: Icon(icon, size: 24, color: foregroundColor),
    );
  }
}

class StatPanel extends StatelessWidget {
  const StatPanel({
    super.key,
    required this.value,
    required this.label,
    this.positive = false,
  });

  final int value;
  final String label;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      accentColor: positive ? AppColors.confirm : AppColors.line,
      padding: const EdgeInsets.fromLTRB(19, 14, 16, 14),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$value',
              style: AppText.serif(38, lineHeight: 40, tracking: -0.02),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppText.sans(13, lineHeight: 17, color: AppColors.inkSoft),
            ),
          ],
        ),
      ),
    );
  }
}
