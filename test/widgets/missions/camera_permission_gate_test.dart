import 'package:ezanvakti/core/di/service_locator.dart';
import 'package:ezanvakti/core/services/camera_permission_service.dart';
import 'package:ezanvakti/presentation/widgets/missions/camera_permission_gate.dart';
import 'package:ezanvakti/presentation/widgets/missions/qr_mission.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/permission_fakes.dart';
import '../theme_harness.dart';

void main() {
  late FakeCameraPermission camera;

  void use(FakeCameraPermission fake) {
    camera = fake;
    ServiceLocator().register<CameraPermissionService>(fake);
  }

  Future<void> pump(WidgetTester tester) async {
    addTearDown(
      () => tester.binding.handleAppLifecycleStateChanged(
        AppLifecycleState.resumed,
      ),
    );
    await tester.pumpWidget(
      wrapWithTheme(CameraPermissionGate(builder: (_) => const Text('kamera'))),
    );
    await tester.pumpAndSettle();
  }

  Future<void> leaveAndReturn(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
  }

  testWidgets('Izin varken kamera sorulmadan acilir', (tester) async {
    use(FakeCameraPermission());
    await pump(tester);

    expect(find.text('kamera'), findsOneWidget);
    expect(camera.requests, 0);
  });

  testWidgets('Izin sorulur, verilince kamera acilir', (tester) async {
    use(FakeCameraPermission(current: CameraPermission.askable));
    await pump(tester);

    expect(camera.requests, 1);
    expect(find.text('kamera'), findsOneWidget);
  });

  testWidgets('Ret sonrasi yeniden sorulabiliyorsa Izin ver cikar', (
    tester,
  ) async {
    use(
      FakeCameraPermission(
        current: CameraPermission.askable,
        answer: CameraPermission.askable,
      ),
    );
    await pump(tester);
    // Sistem penceresinin kapanması da öne gelme olayı üretir.
    await leaveAndReturn(tester);

    expect(camera.requests, 1, reason: 'Pencere art arda açılmamalı');
    expect(find.text('Kamera izni kapalı'), findsOneWidget);

    camera.answer = CameraPermission.granted;
    await tester.tap(find.text('İzin ver'));
    await tester.pumpAndSettle();
    expect(find.text('kamera'), findsOneWidget);
  });

  testWidgets('Kapali izin ayarlara goturur, donunce kamera baslar', (
    tester,
  ) async {
    use(
      FakeCameraPermission(
        current: CameraPermission.blocked,
        answer: CameraPermission.blocked,
      ),
    );
    await pump(tester);

    await tester.tap(find.text('Ayarı aç'));
    await tester.pumpAndSettle();
    expect(camera.settingsOpened, 1);
    expect(find.text('kamera'), findsNothing);

    camera.current = CameraPermission.granted;
    await leaveAndReturn(tester);
    expect(find.text('kamera'), findsOneWidget);
  });

  testWidgets('Uygulama arkadayken sorulmaz, one gelince sorulur', (
    tester,
  ) async {
    use(FakeCameraPermission(current: CameraPermission.askable));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await pump(tester);
    expect(camera.requests, 0);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(camera.requests, 1);
    expect(find.text('kamera'), findsOneWidget);
  });

  for (final locale in const [Locale('tr'), Locale('en'), Locale('ar')]) {
    testWidgets('QR gorevi dar ekranda ve buyuk metinde tasmaz ($locale)', (
      tester,
    ) async {
      use(
        FakeCameraPermission(
          current: CameraPermission.blocked,
          answer: CameraPermission.blocked,
        ),
      );
      tester.view.physicalSize = const Size(320, 420);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        wrapWithTheme(
          MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2)),
            child: QrMission(expected: 'mutfak', onCompleted: () {}),
          ),
          locale: locale,
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byKey(kCameraPermissionButtonKey), findsOneWidget);
    });
  }
}
