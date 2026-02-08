import 'dart:ui' as ui;

import 'constraints.dart';
import 'layout_child.dart';

/// ----------------------------
/// Простой прямоугольный узел, увеличивающийся при касании
/// ----------------------------
class Node extends LayoutChild {
  final ui.Color color;
  final ui.Size baseSize;
  static const defaultScale = 2.0;
  double scale = defaultScale;

  Node(this.baseSize, this.color);

  @override
  ui.Size truncateSelf(Constraints constraints) {
    final desired = ui.Size(baseSize.width * scale, baseSize.height * scale);
    final constrained = constraints.constrain(desired);

    if (desired != constrained) {
      caption.color = ui.Color.fromARGB(255, 255, 255, 255);
    }

    if (desired == constrained) {
      caption.color = ui.Color.fromARGB(0, 0, 0, 0);
    }

    size = constrained;
    return size;
  }

  @override
  void paint(ui.Canvas canvas) {
    final paint = ui.Paint()..color = color;
    final rect = offset & size;
    canvas.drawRect(rect, paint);
    caption.render(canvas, offset);
  }

  @override
  void onTap() {
    scale += 0.2;
    if (scale > defaultScale + 1) scale = defaultScale;
  }
}
