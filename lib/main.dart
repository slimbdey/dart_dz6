import 'dart:ui' as ui;

import 'classes/app.dart';
import 'classes/layout_child.dart';
import 'classes/node.dart';
import 'classes/vertical_layout_manager.dart';

void main() {
  final view = ui.PlatformDispatcher.instance.views.first;
  final layoutManager = VerticalLayoutManager(
    spacing: 30.0,
    children: <LayoutChild>[
      Node(const ui.Size(500, 200), const ui.Color.fromARGB(255, 235, 122, 122)),
      Node(const ui.Size(300, 300), const ui.Color.fromARGB(255, 97, 178, 245)),
      Node(const ui.Size(400, 600), const ui.Color.fromARGB(255, 124, 204, 128)),
    ],
  );

  final app = App(view, layoutManager);

  ui.PlatformDispatcher.instance
    ..onBeginFrame = app.onBeginFrame
    ..onPointerDataPacket = app.onPointerDataPacket
    ..onMetricsChanged = () {
      app.scheduleFrame();
    };

  app.scheduleFrame();
}
