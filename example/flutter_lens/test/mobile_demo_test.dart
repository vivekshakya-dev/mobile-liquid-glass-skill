import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter_test/flutter_test.dart';

void label(
    ui.Canvas c, String value, double x, double y, double size, ui.Color color,
    {bool bold = false}) {
  final builder = ui.ParagraphBuilder(ui.ParagraphStyle(
      fontFamily: 'DemoFont',
      fontSize: size,
      fontWeight: bold ? ui.FontWeight.w700 : ui.FontWeight.w400))
    ..pushStyle(ui.TextStyle(color: color))
    ..addText(value);
  final para = builder.build()
    ..layout(const ui.ParagraphConstraints(width: 300));
  c.drawParagraph(para, ui.Offset(x, y));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('original mobile UI uses optical material under navigation labels',
      () async {
    final fontCandidates = [
      if (Platform.isWindows)
        '${Platform.environment["WINDIR"] ?? "C:/Windows"}/Fonts/segoeui.ttf',
      if (Platform.isLinux) '/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf',
      if (Platform.isMacOS) '/System/Library/Fonts/Supplemental/Arial.ttf',
    ];
    for (final font in fontCandidates) {
      final file = File(font);
      if (file.existsSync()) {
        await ui.loadFontFromList(file.readAsBytesSync(),
            fontFamily: 'DemoFont');
        break;
      }
    }
    final prog = await ui.FragmentProgram.fromAsset('shaders/lens.frag');
    final record = ui.PictureRecorder();
    final c = ui.Canvas(record);
    const size = ui.Size(310, 500);
    final p = ui.Paint();
    c.drawRect(ui.Offset.zero & size, p..color = const ui.Color(0xff0b1425));
    label(c, '08:41', 18, 8, 11, const ui.Color(0xffdbe6f3), bold: true);
    label(c, 'Fieldnotes', 20, 41, 28, const ui.Color(0xfff3f5fc), bold: true);
    label(c, 'Find a little wonder today.', 20, 78, 12,
        const ui.Color(0xff98aec8));
    final hero = ui.RRect.fromRectAndRadius(
        const ui.Rect.fromLTWH(16, 108, 278, 226),
        const ui.Radius.circular(24));
    c.save();
    c.clipRRect(hero);
    c.drawRect(
        hero.outerRect,
        p
          ..shader = ui.Gradient.linear(
              const ui.Offset(20, 110), const ui.Offset(275, 340), [
            const ui.Color(0xff5864b7),
            const ui.Color(0xffdb8855),
            const ui.Color(0xfff4bc78)
          ], const [
            0.0,
            0.55,
            1.0
          ]));
    p.shader = null;
    c.drawCircle(
        const ui.Offset(226, 165), 28, p..color = const ui.Color(0xfff8d7a2));
    final hills = ui.Path()
      ..moveTo(12, 275)
      ..quadraticBezierTo(92, 156, 179, 250)
      ..quadraticBezierTo(244, 170, 310, 232)
      ..lineTo(310, 340)
      ..lineTo(12, 340)
      ..close();
    c.drawPath(hills, p..color = const ui.Color(0xff445477));
    final foreground = ui.Path()
      ..moveTo(12, 291)
      ..quadraticBezierTo(88, 242, 158, 291)
      ..quadraticBezierTo(230, 242, 310, 270)
      ..lineTo(310, 340)
      ..lineTo(12, 340)
      ..close();
    c.drawPath(foreground, p..color = const ui.Color(0xff264760));
    label(c, 'Desert light', 30, 287, 20, const ui.Color(0xfff9f5ee),
        bold: true);
    c.restore();
    label(c, 'Explore', 20, 352, 20, const ui.Color(0xfff3f5fc), bold: true);
    for (int i = 0; i < 3; i++) {
      final x = 18.0 + i * 94;
      c.drawRRect(
          ui.RRect.fromRectAndRadius(
              ui.Rect.fromLTWH(x, 385, 86, 100), const ui.Radius.circular(13)),
          p
            ..color = [
              const ui.Color(0xff4260a0),
              const ui.Color(0xffc77e55),
              const ui.Color(0xff478a91)
            ][i]);
      c.drawCircle(
          ui.Offset(x + 65, 400), 14, p..color = const ui.Color(0xffe2d6aa));
    }
    final sourcePic = record.endRecording();
    final bg = await sourcePic.toImage(310, 500);
    final resultRecorder = ui.PictureRecorder();
    final canvas = ui.Canvas(resultRecorder);
    canvas.drawImage(bg, ui.Offset.zero, ui.Paint());
    final shadow = ui.RRect.fromRectAndRadius(
        const ui.Rect.fromLTWH(50, 395, 210, 96), const ui.Radius.circular(24));
    canvas.drawRRect(
        shadow.shift(const ui.Offset(0, 5)),
        ui.Paint()
          ..color = const ui.Color(0x88000000)
          ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 9));
    final shader = prog.fragmentShader()
      ..setFloat(0, 310)
      ..setFloat(1, 500)
      ..setFloat(2, 155)
      ..setFloat(3, 443)
      ..setImageSampler(0, bg);
    canvas.drawRect(
        const ui.Rect.fromLTWH(49, 394, 212, 98), ui.Paint()..shader = shader);
    canvas.drawRRect(shadow, ui.Paint()..color = const ui.Color(0x77101b2a));
    canvas.drawRRect(
        shadow,
        ui.Paint()
          ..style = ui.PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = const ui.Color(0x99ffffff));
    for (final (x, icon, text) in [
      (85.0, '○', 'Home'),
      (155.0, '◇', 'Explore'),
      (225.0, '♡', 'Saved')
    ]) {
      canvas.drawCircle(
          ui.Offset(x, 429),
          19,
          ui.Paint()
            ..color = text == 'Home'
                ? const ui.Color(0xaa102032)
                : const ui.Color(0x330e1b2e));
      final line = ui.Paint()
        ..color = const ui.Color(0xffffffff)
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeJoin = ui.StrokeJoin.round;
      if (text == 'Explore') {
        final diamond = ui.Path()
          ..moveTo(x, 421)
          ..lineTo(x + 8, 429)
          ..lineTo(x, 437)
          ..lineTo(x - 8, 429)
          ..close();
        canvas.drawPath(diamond, line);
      } else {
        label(canvas, icon, x - 9, 415, 23, const ui.Color(0xffffffff),
            bold: true);
      }
      label(canvas, text, x - 15, 456, 11, const ui.Color(0xffffffff),
          bold: true);
    }
    final outputPic = resultRecorder.endRecording();
    final output = await outputPic.toImage(310, 500);
    final png = await output.toByteData(format: ui.ImageByteFormat.png);
    final folder = Directory('../../evidence')..createSync(recursive: true);
    File('${folder.path}/mobile-nav.png')
        .writeAsBytesSync(png!.buffer.asUint8List());
    expect(output.width, 310);
    expect(output.height, 500);
    output.dispose();
    outputPic.dispose();
    shader.dispose();
    bg.dispose();
    sourcePic.dispose();
  });
}
