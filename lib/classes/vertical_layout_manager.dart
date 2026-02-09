import 'dart:ui' as ui;
import 'dart:math' as math;
import 'constraints.dart';
import 'layout_child.dart';

/// ----------------------------
/// Вертикальный менеджер размещения
/// ----------------------------
class VerticalLayoutManager {
  Constraints constraints;
  final double spacing;
  final List<LayoutChild> children;

  VerticalLayoutManager({
    required this.children,
    required this.spacing,
    Constraints? constraints,
  }) : constraints = constraints ?? Constraints.empty;

  void recalculate() {
    double y = constraints.minHeight;

    for (final child in children) {
      final remainingHeight = math.max(constraints.minHeight, constraints.maxHeight - y);
      final childConstraints = Constraints(
        constraints.minWidth,
        constraints.minHeight,
        constraints.maxWidth,
        remainingHeight,
      );

      child.offset = ui.Offset(constraints.minWidth, y);
      final measured = child.truncateSelf(childConstraints);
      y += (measured.height + spacing);
    }
  }

  void paint(ui.Canvas canvas) {
    for (final child in children) {
      child.paint(canvas);
    }
  }

  bool handleTap(ui.Offset position) {
    for (final child in children) {
      final childSpace = ui.Rect.fromLTWH(
        child.offset.dx,
        child.offset.dy,
        child.size.width,
        child.size.height,
      );
      if (childSpace.contains(position)) {
        child.onTap();
        recalculate();

        return true;
      }
    }

    return false;
  }
}
