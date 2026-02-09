import 'dart:ui' as ui;

import 'constraints.dart';
import 'vertical_layout_manager.dart';

/// ----------------------------
/// Приложение: держит состояние, строит Scene, слушает события
/// ----------------------------
class App {
  final ui.FlutterView view;
  final VerticalLayoutManager layout;

  App(this.view, this.layout);

  void scheduleFrame() => ui.PlatformDispatcher.instance.scheduleFrame();

  void onBeginFrame(Duration timeStamp) {
    final screenSize = view.physicalSize;
    final constraints = Constraints(50, 50, screenSize.width - 100, screenSize.height - 50);
    layout.constraints = constraints;

    layout.recalculate();

    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);

    final bgPaint = ui.Paint()..color = const ui.Color.fromARGB(255, 255, 255, 255);
    canvas.drawRect(
      ui.Rect.fromLTWH(0, 0, screenSize.width, screenSize.height),
      bgPaint,
    );

    layout.paint(canvas);

    final picture = recorder.endRecording();

    final builder = ui.SceneBuilder();
    builder.addPicture(ui.Offset.zero, picture);

    final scene = builder.build();
    view.render(scene);

    picture.dispose();
    scene.dispose();
  }

  void onPointerDataPacket(ui.PointerDataPacket packet) {
    for (final d in packet.data) {
      if (d.change == ui.PointerChange.down) {
        final pos = ui.Offset(d.physicalX, d.physicalY);
        final hit = layout.handleTap(pos);
        if (hit) {
          scheduleFrame();
        }
      }
    }
  }
}
