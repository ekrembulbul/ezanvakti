import 'package:ezanvakti/core/di/service_locator.dart';
import 'package:ezanvakti/core/models/location.dart';
import 'package:ezanvakti/features/location/domain/location_repository.dart';
import 'package:ezanvakti/features/permissions/domain/permission_setup.dart';
import 'package:ezanvakti/presentation/pages/app_root.dart';
import 'package:ezanvakti/presentation/screens/permission_setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/permission_fakes.dart';
import '../theme_harness.dart';

void main() {
  late PermissionFixture f;
  var finished = 0;
  setUp(() {
    f = PermissionFixture();
    finished = 0;
  });

  Future<PermissionSetup> pump(
    WidgetTester tester, {
    required bool isAndroid,
    Locale locale = const Locale('tr'),
  }) async {
    final setup = f.build(isAndroid: isAndroid);
    await tester.pumpWidget(
      wrapWithTheme(
        PermissionSetupScreen(
          setup: setup,
          steps: await setup.pendingSteps(),
          onFinished: () => finished++,
        ),
        locale: locale,
      ),
    );
    await tester.pumpAndSettle();
    return setup;
  }

  testWidgets('izin verilince düğmenin yerine onay işareti gelir', (
    tester,
  ) async {
    await pump(tester, isAndroid: false);
    expect(find.text('İzin ver'), findsNWidgets(2));

    f.notifications.permissionGranted = true;
    await tester.tap(find.text('İzin ver').first);
    await tester.pumpAndSettle();

    expect(find.text('İzin ver'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
  });

  testWidgets('reddedilen izinde düğme ayara döner', (tester) async {
    f.alarms.supported = false;
    await pump(tester, isAndroid: false);
    await tester.tap(find.text('İzin ver'));
    await tester.pumpAndSettle();
    expect(find.text('Ayarı aç'), findsOneWidget);
  });

  testWidgets('ayardan dönünce pil satırı güncellenir', (tester) async {
    f.notifications.permissionGranted = true;
    f.device.status = battery('samsung', ignoring: false);
    await pump(tester, isAndroid: true);
    expect(find.text('Pil kısıtlaması'), findsOneWidget);
    expect(find.text('Otomatik başlatma'), findsNothing);

    await tester.tap(find.text('Ayarı aç'));
    await tester.pumpAndSettle();
    expect(find.text('Ayarı aç'), findsOneWidget);

    f.device.status = battery('samsung', ignoring: true);
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('Ayarı aç'), findsNothing);
  });

  testWidgets('Devam izin vermeden de geçer ve ekranı kapatır', (tester) async {
    final setup = await pump(tester, isAndroid: false);
    await tester.tap(find.text('Devam'));
    await tester.pumpAndSettle();
    expect(finished, 1);
    expect(await setup.pendingSteps(), isEmpty);
  });

  for (final locale in const [Locale('tr'), Locale('en'), Locale('ar')]) {
    for (final scale in const [1.0, 2.0]) {
      testWidgets('dar ekranda taşmaz: $locale x$scale', (tester) async {
        tester.view
          ..physicalSize = const Size(320, 568)
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        f.exact.allowed = false;
        f.device.status = battery('xiaomi', ignoring: false);
        final setup = f.build(isAndroid: true);
        final steps = await setup.pendingSteps();
        expect(steps, hasLength(4));
        await tester.pumpWidget(
          wrapWithTheme(
            MediaQuery(
              data: MediaQueryData(
                size: const Size(320, 568),
                textScaler: TextScaler.linear(scale),
              ),
              child: PermissionSetupScreen(
                setup: setup,
                steps: steps,
                onFinished: () {},
              ),
            ),
            locale: locale,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('konum seçiliyken izin ekranı ana ekrandan önce açılır', (
    tester,
  ) async {
    await f.storage.saveActiveLocation(
      const Location(
        id: '1',
        province: 'Istanbul',
        district: 'Kadikoy',
        latitude: 40.98,
        longitude: 29.02,
        cityId: 9541,
      ),
    );
    ServiceLocator()
      ..register<LocationRepository>(LocationRepository(storage: f.storage))
      ..register<PermissionSetup>(f.build(isAndroid: false));

    await tester.pumpWidget(wrapWithTheme(const AppRoot()));
    await tester.pumpAndSettle();

    expect(find.byType(PermissionSetupScreen), findsOneWidget);
  });
}
