import 'package:material_ui/material_ui.dart';

import '../../extensions/custom_context_extension.dart';
import '../button/furio_button.dart';
import '../button/furio_secondary_button.dart';
import '../icon/furio_icon.dart';

/// Displays a warning with a primary action and an optional secondary action.
class WarningStateWidget extends StatelessWidget {
  const WarningStateWidget({
    required this.icon,
    required this.title,
    required this.description,
    required this.button,
    this.secondaryButton,
    super.key,
  });

  final FurioIcon icon;
  final String title;
  final String description;
  final FurioButton button;
  final FurioSecondaryButton? secondaryButton;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      ExcludeSemantics(child: icon),
      const SizedBox(height: 16),
      Semantics(
        header: true,
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: context.typo.size24(weight: FontWeight.w700),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        description,
        textAlign: TextAlign.center,
        style: context.typo.size16(color: context.color.textSecondary),
      ),
      const SizedBox(height: 24),
      button,
      if (secondaryButton case final secondary?) ...[
        const SizedBox(height: 8),
        secondary,
      ],
    ],
  );
}
