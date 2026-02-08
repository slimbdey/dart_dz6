import 'dart:ui' as ui;

import 'package:dz/classes/text_element.dart';
import 'constraints.dart';

/// ----------------------------
/// Абстракция дочернего объекта в лейауте
/// ----------------------------
abstract class LayoutChild {
  ui.Offset offset = ui.Offset.zero;
  ui.Size size = ui.Size.zero;
  late TextElement caption = TextElement();

  ui.Size truncateSelf(Constraints constraints);

  void paint(ui.Canvas canvas);

  void onTap() {}
}
