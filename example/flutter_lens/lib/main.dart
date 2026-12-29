// Keep compatibility with stable Flutter SDKs that expose Material via this import.
// ignore_for_file: deprecated_member_use
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: LensDemo()));

class LensDemo extends StatefulWidget {
  const LensDemo({super.key});
  @override
  State<LensDemo> createState() => _LensDemoState();
}

class _LensDemoState extends State<LensDemo> {
  ui.FragmentProgram? program;
  ui.Image? scene;
  double phase = 0;
  Offset center = const Offset(155, 150);
  String mode = 'Optical';
  int token = 0;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      program = await ui.FragmentProgram.fromAsset('shaders/lens.frag');
    } catch (_) {
      mode = 'Solid';
    }
    await updateScene();
  }

  Future<void> updateScene() async {
    final request = ++token;
    final picture = ui.PictureRecorder();
    final c = Canvas(picture);
    final p = Paint()..color = const Color(0xff12263b);
    c.drawRect(const Rect.fromLTWH(0, 0, 310, 300), p);
    p.color = const Color(0xff47aaca);
    p.strokeWidth = 3;
    for (double x = phase - 25; x < 310; x += 25) {
      c.drawLine(Offset(x, 0), Offset(x, 300), p);
    }
    p.color = const Color(0xffffb15d);
    for (double y = phase / 2; y < 300; y += 25) {
      c.drawLine(Offset(0, y), Offset(310, y), p);
    }
    p.color = Colors.white;
    c.drawCircle(const Offset(20, 20), 9, p);
    final pic = picture.endRecording();
    final image = await pic.toImage(310, 300);
    pic.dispose();
    if (!mounted || request != token) {
      image.dispose();
      return;
    }
    final previous = scene;
    setState(() {
      scene = image;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => previous?.dispose());
  }

  @override
  void dispose() {
    scene?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Optical lens proof')),
      body: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        SizedBox(
            width: 310,
            height: 300,
            child: GestureDetector(
                onPanUpdate: (d) => setState(() {
                      center = Offset(
                          (center.dx + d.delta.dx).clamp(106, 204).toDouble(),
                          (center.dy + d.delta.dy).clamp(49, 251).toDouble());
                    }),
                child: CustomPaint(
                    painter: LensPainter(scene, program, mode, center)))),
        const Text('Move scene beneath the lens'),
        Slider(
            value: phase,
            max: 25,
            onChanged: (v) {
              setState(() => phase = v);
              updateScene();
            }),
        SegmentedButton<String>(segments: const [
          ButtonSegment(value: 'Optical', label: Text('Optical')),
          ButtonSegment(value: 'Frost', label: Text('Frost')),
          ButtonSegment(value: 'Solid', label: Text('Solid'))
        ], selected: {
          mode
        }, onSelectionChanged: (s) => setState(() => mode = s.first)),
      ])));
}

class LensPainter extends CustomPainter {
  final ui.Image? scene;
  final ui.FragmentProgram? program;
  final String mode;
  final Offset center;
  LensPainter(this.scene, this.program, this.mode, this.center);
  @override
  void paint(Canvas c, Size size) {
    final source = scene;
    if (source == null) return;
    c.drawImage(source, Offset.zero, Paint());
    final rect = Rect.fromCenter(center: center, width: 210, height: 96);
    final shape = RRect.fromRectAndRadius(rect, const Radius.circular(24));
    if (mode == 'Optical' && program != null) {
      final shader = program!.fragmentShader();
      shader.setFloat(0, 310);
      shader.setFloat(1, 300);
      shader.setFloat(2, center.dx);
      shader.setFloat(3, center.dy);
      shader.setImageSampler(0, source);
      c.drawRect(rect.inflate(1), Paint()..shader = shader);
      shader.dispose();
    } else if (mode == 'Frost') {
      c.save();
      c.clipRRect(shape);
      c.saveLayer(rect,
          Paint()..imageFilter = ui.ImageFilter.blur(sigmaX: 7, sigmaY: 7));
      c.drawImage(source, Offset.zero, Paint());
      c.restore();
      c.drawRRect(shape, Paint()..color = const Color(0x3377aacc));
      c.restore();
    } else {
      c.drawRRect(shape, Paint()..color = const Color(0xff274460));
    }
    c.drawRRect(
        shape,
        Paint()
          ..color = const Color(0x99ffffff)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1);
  }

  @override
  bool shouldRepaint(covariant LensPainter old) => true;
}
