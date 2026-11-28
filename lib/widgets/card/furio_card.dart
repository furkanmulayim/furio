import 'package:material_ui/material_ui.dart';

import '../../extensions/custom_context_extension.dart';
import '../../theme/shapes/custom_corners.dart';

class FurioCard extends StatelessWidget {
  const FurioCard({
    required this.child,
    this.title,
    this.subtitle,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = CustomCorners.panel,
    super.key,
  });

  final Widget child;
  final String? title;
  final String? subtitle;
  final EdgeInsetsGeometry padding;
  final BorderRadiusGeometry borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final styles = context.typo;
    return Container(
      padding: padding,
      decoration: BoxDecoration(color: colors.card, borderRadius: borderRadius),
      foregroundDecoration: BoxDecoration(
        border: Border.all(color: colors.border),
        borderRadius: borderRadius,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null)
              Text(title!, style: styles.size18(weight: FontWeight.w600)),
            if (title != null && subtitle != null) const SizedBox(height: 4),
            if (subtitle != null)
              Text(
                subtitle!,
                style: styles.size14(color: colors.textSecondary),
              ),
            if (title != null || subtitle != null) const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}
