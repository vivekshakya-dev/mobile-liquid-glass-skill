// Keep compatibility with stable Flutter SDKs that expose Material via this import.
// ignore_for_file: deprecated_member_use
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_glass_lens/main.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('mode controls are visible and selectable', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LensDemo()));
    expect(find.text('Optical'), findsOneWidget);
    await tester.tap(find.text('Solid'));
    await tester.pump();
    final segmented = tester
        .widget<SegmentedButton<String>>(find.byType(SegmentedButton<String>));
    expect(segmented.selected, {'Solid'});
  });
}
