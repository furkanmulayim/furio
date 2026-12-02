import 'package:material_ui/material_ui.dart';

class FurioButton extends StatelessWidget {
  static const double _minimumHeight = 44;
  static const double _footerPadding = 16;
  static const double _footerFadeHeight = 36;

  const FurioButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.enabled = true,
    this.isLoading = false,
    this.height = _minimumHeight,
    super.key,
  }) : _fillsWidth = false,
       withFooterGradient = false;

  const FurioButton._big({
    required this.label,
    required this.onPressed,
    this.icon,
    this.enabled = true,
    this.isLoading = false,
    this.height = _minimumHeight,
    this.withFooterGradient = false,
    super.key,
  }) : _fillsWidth = true;

  const factory FurioButton.mini({
    required String label,
    required VoidCallback? onPressed,
    IconData? icon,
    bool enabled,
    bool isLoading,
    double height,
    Key? key,
  }) = FurioButton;

  /// Fills the available width when the parent provides a finite width.
  ///
  /// Use Expanded around the button to fill the remaining space in a Row.
  /// Set [withFooterGradient] when placing the button over scrolling content
  /// at the bottom of a Stack. Use [footerInset] as the content's bottom inset.
  const factory FurioButton.big({
    required String label,
    required VoidCallback? onPressed,
    IconData? icon,
    bool enabled,
    bool isLoading,
    double height,
    bool withFooterGradient,
    Key? key,
  }) = FurioButton._big;

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool enabled;
  final bool isLoading;
  final double height;
  final bool withFooterGradient;
  final bool _fillsWidth;

  double get _buttonHeight => height < _minimumHeight ? _minimumHeight : height;

  /// Height occupied by the button, padding, and fade when used as a footer.
  double get footerInset => withFooterGradient
      ? _buttonHeight + 2 * _footerPadding + _footerFadeHeight
      : 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final button = FilledButton(
      style: FilledButton.styleFrom(
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: enabled && !isLoading ? onPressed : null,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLoading) ...[
            SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.onSurface.withValues(alpha: 0.38),
                semanticsLabel: 'Yükleniyor',
              ),
            ),
            const SizedBox(width: 8),
          ] else if (icon != null) ...[
            Icon(icon, size: 18),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
    if (!_fillsWidth) {
      return Align(
        widthFactor: 1,
        heightFactor: 1,
        child: SizedBox(height: _buttonHeight, child: button),
      );
    }

    final fullWidthButton = LayoutBuilder(
      builder: (context, constraints) => SizedBox(
        width: constraints.hasBoundedWidth ? constraints.maxWidth : null,
        height: _buttonHeight,
        child: button,
      ),
    );
    if (!withFooterGradient) return fullWidthButton;

    final background = Theme.of(context).scaffoldBackgroundColor;
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [background.withValues(alpha: 0), background],
                  stops: [0, _footerFadeHeight / footerInset],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            _footerPadding,
            _footerPadding + _footerFadeHeight,
            _footerPadding,
            _footerPadding,
          ),
          child: fullWidthButton,
        ),
      ],
    );
  }
}
