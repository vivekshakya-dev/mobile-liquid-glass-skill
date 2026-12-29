import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('shader renders real displaced pixels at two scene phases', () async {
    final prog = await ui.FragmentProgram.fromAsset('shaders/lens.frag');
    final out = Directory('../../evidence')..createSync(recursive: true);
    for (final phase in [0.0, 12.0]) {
      final source = ui.PictureRecorder();
      final canvas = ui.Canvas(source);
      final paint = ui.Paint()..color = const ui.Color(0xff12263b);
      canvas.drawRect(const ui.Rect.fromLTWH(0, 0, 310, 300), paint);
      paint
        ..color = const ui.Color(0xff47aaca)
        ..strokeWidth = 3;
      for (double x = phase - 25; x < 310; x += 25) {
        canvas.drawLine(ui.Offset(x, 0), ui.Offset(x, 300), paint);
      }
      paint.color = const ui.Color(0xffffb15d);
      for (double y = phase / 2; y < 300; y += 25) {
        canvas.drawLine(ui.Offset(0, y), ui.Offset(310, y), paint);
      }
      paint.color = const ui.Color(0xffffffff);
      canvas.drawCircle(const ui.Offset(20, 20), 9, paint);
      final srcPic = source.endRecording();
      final image = await srcPic.toImage(310, 300);
      final recorder = ui.PictureRecorder();
      final c = ui.Canvas(recorder);
      c.drawImage(image, ui.Offset.zero, ui.Paint());
      final shader = prog.fragmentShader()
        ..setFloat(0, 310)
        ..setFloat(1, 300)
        ..setFloat(2, 155)
        ..setFloat(3, 150)
        ..setImageSampler(0, image);
      c.drawRect(const ui.Rect.fromLTWH(49, 101, 212, 98),
          ui.Paint()..shader = shader);
      final rendered = recorder.endRecording();
      final result = await rendered.toImage(310, 300);
      final raw = await result.toByteData();
      final original = await image.toByteData();
      int changed = 0;
      for (int y = 106; y < 120; y++) {
        for (int x = 70; x < 240; x++) {
          final pixel = (y * 310 + x) * 4;
          if (raw!.getUint32(pixel) != original!.getUint32(pixel)) changed++;
        }
      }
      expect(changed, greaterThan(100));
      if (phase == 0.0) {
        // At x155/y111 the source is dark blue, but a refracted amber line
        // moves into that pixel. Tint/highlight alone cannot produce this.
        final pixel = (111 * 310 + 155) * 4;
        expect(original!.getUint8(pixel), lessThan(50));
        expect(raw!.getUint8(pixel), greaterThan(220));
        expect(raw.getUint8(pixel + 1), greaterThan(150));
      }
      final png = await result.toByteData(format: ui.ImageByteFormat.png);
      File('${out.path}/optical-${phase.toInt()}.png')
          .writeAsBytesSync(png!.buffer.asUint8List());
      result.dispose();
      rendered.dispose();
      shader.dispose();
      image.dispose();
      srcPic.dispose();
    }
  });
}
