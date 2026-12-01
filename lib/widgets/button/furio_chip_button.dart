import 'package:material_ui/material_ui.dart';

import '../../extensions/custom_context_extension.dart';
import '../../theme/shapes/custom_corners.dart';
import '../icon/furio_icon.dart';

class FurioChipOption<T> {
  const FurioChipOption({
    required this.value,
    required this.label,
    this.icon,
    this.enabled = true,
  });

  final T value;
  final String label;
  final String? icon;
  final bool enabled;
}

/// Seçeneklerden tek bir tanesini seçili gösterir.
class FurioChipGroup<T> extends StatelessWidget {
  const FurioChipGroup({
    required this.options,
    required this.value,
    required this.onChanged,
    this.spacing = 8,
    this.centerOnTap = false,
    super.key,
  });

  final List<FurioChipOption<T>> options;

  /// Değer seçeneklerde yoksa ilk seçenek seçili gösterilir.
  final T value;

  /// Yalnızca başka bir seçenek seçildiğinde çağrılır.
  final ValueChanged<T> onChanged;
  final double spacing;

  /// Yatay kaydırma alanında tıklanan seçeneği mümkün olduğunca ortalar.
  final bool centerOnTap;

  @override
  Widget build(BuildContext context) {
    final index = options.indexWhere((option) => option.value == value);
    final selectedIndex = index < 0 ? 0 : index;

    return Wrap(
      spacing: spacing,
      children: [
        for (final (index, option) in options.indexed)
          Builder(
            builder: (chipContext) => FurioChipButton(
              label: option.label,
              icon: option.icon,
              selected: index == selectedIndex,
              onSelected: option.enabled
                  ? (selected) {
                      if (selected) onChanged(option.value);
                      if (centerOnTap) _centerChip(chipContext);
                    }
                  : null,
            ),
          ),
      ],
    );
  }

  void _centerChip(BuildContext context) {
    final binding = WidgetsBinding.instance;
    binding.addPostFrameCallback((_) {
      if (!context.mounted) return;
      final scrollable = Scrollable.maybeOf(context, axis: Axis.horizontal);
      final renderObject = context.findRenderObject();
      if (scrollable == null || renderObject == null) return;

      scrollable.position.ensureVisible(
        renderObject,
        alignment: 0.5,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
      );
    });
    binding.ensureVisualUpdate();
  }
}

/// Seçim durumunu [onSelected] üzerinden üst bileşene ileten kompakt buton.
/// Bir grupta tek seçim için [FurioChipGroup] kullanılır.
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
    final background = selected ? colors.primary : colors.border;
    final foreground = selected ? colors.onPrimary : colors.textPrimary;
    final leading = icon;

    return ChoiceChip(
      label: Text(label, overflow: TextOverflow.ellipsis),
      selected: selected,
      onSelected: onSelected,
      avatar: leading == null
          ? null
          : FurioIcon(path: leading, size: 18, color: foreground),
      avatarBoxConstraints: const BoxConstraints.tightFor(
        width: 18,
        height: 18,
      ),
      labelStyle: context.typo.size15(
        color: foreground,
        weight: selected ? FontWeight.w600 : null,
      ),
      color: WidgetStateProperty.resolveWith((states) {
        if (enabled && states.contains(WidgetState.hovered)) {
          return Color.alphaBlend(
            foreground.withValues(alpha: 0.04),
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
