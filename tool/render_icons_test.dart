// Gera os PNGs dos ícones a partir do SVG do site (Boot-Telegram/static/pwa/icon.svg).
// Rodar: flutter test tool/render_icons_test.dart   (depois: dart run flutter_launcher_icons e flutter_native_splash:create)
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _render(WidgetTester tester, String svg, String out, double size, {bool opaque = false}) async {
  final key = GlobalKey();
  await tester.pumpWidget(Directionality(
    textDirection: TextDirection.ltr,
    child: Center(
      child: RepaintBoundary(
        key: key,
        child: SizedBox(width: size, height: size, child: SvgPicture.string(svg, width: size, height: size)),
      ),
    ),
  ));
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    var image = await boundary.toImage();
    if (opaque) {
      final rec = ui.PictureRecorder();
      final canvas = Canvas(rec)..drawColor(const Color(0xFF5B47F5), BlendMode.src);
      canvas.drawImage(image, Offset.zero, Paint());
      image = await rec.endRecording().toImage(image.width, image.height);
    }
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File(out).writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('renderiza ícones', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1200, 1200);
    final svg = File('assets/icon/icon.svg').readAsStringSync();
    // loja / iOS: quadrado cheio, sem transparência (a Apple arredonda os cantos)
    await _render(tester, svg.replaceFirst('rx="112"', 'rx="0"'), 'assets/icon/icon-1024.png', 1024, opaque: true);
    // dentro do app
    await _render(tester, svg, 'assets/icon/icon.png', 512);
    // Android adaptativo: só a etiqueta, dentro da zona segura
    final fg = svg
        .replaceFirst(RegExp(r'<rect [^>]*/>'), '')
        .replaceFirst('translate(88 88) scale(14)', 'translate(152 152) scale(8.7)');
    await _render(tester, fg, 'assets/icon/foreground.png', 1024);
    // splash (Android 12+ recorta um círculo; a etiqueta fica no centro)
    await _render(tester, fg, 'assets/icon/splash.png', 768);
  });
}
