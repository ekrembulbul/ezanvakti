import 'dart:math';

import 'package:ezanvakti/presentation/widgets/missions/torch_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../theme_harness.dart';

void main() {
  Future<void> pump(
    WidgetTester tester,
    TorchState state, {
    VoidCallback? onPressed,
    Brightness brightness = Brightness.dark,
    Color behind = Colors.transparent,
  }) => tester.pumpWidget(
    wrapWithTheme(
      Scaffold(
        body: ColoredBox(
          color: behind,
          child: TorchButton(state: state, onPressed: onPressed),
        ),
      ),
      brightness: brightness,
    ),
  );

  /// Düğme kamera görüntüsünün üstünde duruyor; arkası simsiyah da bembeyaz
  /// da olabilir. Oran, ikonun düğme zeminiyle WCAG kontrastıdır.
  double contrastOver(WidgetTester tester, Color behind) {
    final element = tester.element(find.byType(Icon));
    final icon = IconTheme.of(element).color!;
    final material = tester.widget<Material>(
      find.descendant(
        of: find.byType(IconButton),
        matching: find.byType(Material),
      ),
    );
    final ground = Color.alphaBlend(
      material.color ?? Colors.transparent,
      behind,
    );
    final a = icon.computeLuminance();
    final b = ground.computeLuminance();
    return (max(a, b) + 0.05) / (min(a, b) + 0.05);
  }

  for (final brightness in Brightness.values) {
    for (final state in [TorchState.off, TorchState.on]) {
      for (final behind in [Colors.black, Colors.white]) {
        testWidgets('Ikon her zeminde secilir ($brightness, $state, $behind)', (
          tester,
        ) async {
          await pump(
            tester,
            state,
            brightness: brightness,
            behind: behind,
            onPressed: () {},
          );
          await tester.pumpAndSettle();

          // WCAG 1.4.11: grafik öğe için en az 3:1.
          expect(contrastOver(tester, behind), greaterThanOrEqualTo(3));
        });
      }
    }
  }

  testWidgets('Flassiz cihazda dugme hic gorunmez', (tester) async {
    await pump(tester, TorchState.unavailable);

    expect(find.byType(IconButton), findsNothing);
  });

  testWidgets('Kapaliyken acma etiketi tasir', (tester) async {
    await pump(tester, TorchState.off);

    expect(find.byTooltip('Flaşı aç'), findsOneWidget);
  });

  testWidgets('Acikken kapatma etiketi tasir', (tester) async {
    await pump(tester, TorchState.on);

    expect(find.byTooltip('Flaşı kapat'), findsOneWidget);
  });

  testWidgets('Acik ve kapali durum farkli ikon gosterir', (tester) async {
    await pump(tester, TorchState.off);
    final off = tester.widget<Icon>(find.byType(Icon)).icon;
    await pump(tester, TorchState.on);
    final on = tester.widget<Icon>(find.byType(Icon)).icon;

    expect(on, isNot(off));
  });

  testWidgets('Dokunus callbacki tetikler', (tester) async {
    var tapped = 0;
    await pump(tester, TorchState.off, onPressed: () => tapped++);
    await tester.tap(find.byType(IconButton));

    expect(tapped, 1);
  });
}
