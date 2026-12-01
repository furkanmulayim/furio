import 'package:material_ui/material_ui.dart';

import '../theme/colors/custom_colors_extension.dart';
import '../theme/typography/custom_text_styles.dart';

extension CustomContextExtension on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  CustomTextStyles get typo => CustomTextStyles(color);
  CustomColorsExtension get color =>
      Theme.of(this).extension<CustomColorsExtension>() ??
      CustomColorsExtension.fromTheme(Theme.of(this));

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBar(
    SnackBar snackBar,
  ) => ScaffoldMessenger.of(this).showSnackBar(snackBar);
}
