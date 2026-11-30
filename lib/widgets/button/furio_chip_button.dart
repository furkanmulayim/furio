import 'package:material_ui/material_ui.dart';

import '../../extensions/custom_context_extension.dart';
import '../../theme/shapes/custom_corners.dart';
import '../icon/furio_icon.dart';

/// Seçim durumunu [onSelected] üzerinden üst bileşene ileten kompakt buton.
/// Tekli veya çoklu seçimi üst bileşen yönetir.
class FurioChipButton extends StatelessWidget {
  const FurioChipButton({
    required this.label,
    required this.selected,
    this.onSelected,
    this.icon,
    super.key,
  });

  final String label;
  final bool selected;

  /// Null olduğunda buton devre dışı kalır.
  final ValueChanged<bool>? onSelected;

  /// İsteğe bağlı SVG asset yolu.
  final String? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final enabled = onSelected != null;
    final background = enabled && selected
        ? Color.alphaBlend(
            colors.primary.withValues(alpha: 0.06),
            colors.border,
          )
        : colors.border;
    final leading = icon;

    return ChoiceChip(
      label: Text(label, overflow: TextOverflow.ellipsis),
      selected: selected,
      onSelected: onSelected,
      avatar: leading == null
          ? null
          : FurioIcon(path: leading, size: 18, color: colors.textPrimary),
      avatarBoxConstraints: const BoxConstraints.tightFor(
        width: 18,
        height: 18,
      ),
      labelStyle: context.typo.size15(
        color: colors.textPrimary,
        weight: selected ? FontWeight.w600 : null,
      ),
      color: WidgetStateProperty.resolveWith((states) {
        if (enabled && states.contains(WidgetState.hovered)) {
          return Color.alphaBlend(
            colors.primary.withValues(alpha: 0.04),
            background,
          );
        }
        return background;
      }),
      shape: const RoundedRectangleBorder(borderRadius: CustomCorners.chip),
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      labelPadding: EdgeInsetsDirectional.only(start: leading == null ? 0 : 6),
      showCheckmark: false,
      elevation: 0,
      pressElevation: 0,
      materialTapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}
