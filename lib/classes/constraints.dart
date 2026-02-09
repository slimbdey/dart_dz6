import 'dart:ui' as ui;

/// ----------------------------
/// Ограничения лэйаута
/// ----------------------------
class Constraints {
  final double minWidth;
  final double minHeight;
  final double maxWidth;
  final double maxHeight;

  const Constraints(
    this.minWidth,
    this.minHeight,
    this.maxWidth,
    this.maxHeight,
  );

  static const empty = Constraints(0, 0, double.infinity, double.infinity);

  ui.Size constrain(ui.Size size) {
    final w = size.width.clamp(minWidth, maxWidth).toDouble();
    final h = size.height.clamp(minHeight, maxHeight).toDouble();
    return ui.Size(w, h);
  }
}
