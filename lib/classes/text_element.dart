import 'dart:ui' as ui;

/// -----------------------
/// Текстовый элемент
/// -----------------------
class TextElement {
  late ui.Offset position = ui.Offset.zero;
  late String text = 'Обрезан';
  final double fontSize = 80;
  late ui.Color color = const ui.Color.fromARGB(0, 0, 0, 0);

  TextElement();

  void render(ui.Canvas canvas, ui.Offset offset) {
    final paragraphBuilder =
        ui.ParagraphBuilder(
            ui.ParagraphStyle(
              textAlign: ui.TextAlign.left,
              fontSize: fontSize,
              textDirection: ui.TextDirection.ltr,
              fontWeight: ui.FontWeight.w900,
            ),
          )
          ..pushStyle(ui.TextStyle(color: color))
          ..addText(text);

    ui.Paragraph paragraph = paragraphBuilder.build()
      ..layout(const ui.ParagraphConstraints(width: 500));

    position = ui.Offset(offset.dx + 200, offset.dy + 100);
    canvas.drawParagraph(paragraph, position);
  }
}
