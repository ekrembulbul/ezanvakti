import 'package:ezanvakti/core/models/mission_session.dart';
import 'package:ezanvakti/core/services/device_settings_service.dart';
import 'package:ezanvakti/features/permissions/domain/permission_setup.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/permission_fakes.dart';

void main() {
  late PermissionFixture f;
  setUp(() => f = PermissionFixture());

  group('iOS', () {
    test('bildirim ve alarm izni istenir', () async {
      expect(await f.build(isAndroid: false).pendingSteps(), [
        PermissionStep.notifications,
        PermissionStep.alarms,
      ]);
    });

    test('alarm desteklenmiyorsa satırı yok', () async {
      f.alarms.supported = false;
      expect(await f.build(isAndroid: false).pendingSteps(), [
        PermissionStep.notifications,
      ]);
    });

    test(
      'ilk istek sistem penceresini açar, reddedilince ayara gider',
      () async {
        f.alarms.granted = false;
        final setup = f.build(isAndroid: false);

        expect(setup.opensSettings(PermissionStep.notifications), isFalse);
        await setup.request(PermissionStep.notifications);
        expect(f.notifications.permissionRequestCount, 1);
        expect(f.appSettingsOpened, 0);

        expect(setup.opensSettings(PermissionStep.notifications), isTrue);
        await setup.request(PermissionStep.notifications);
        expect(f.notifications.permissionRequestCount, 1);
        expect(f.appSettingsOpened, 1);
      },
    );
  });

  group('Android', () {
    test('sade telefonda yalnız bildirim sorulur', () async {
      expect(await f.build(isAndroid: true).pendingSteps(), [
        PermissionStep.notifications,
      ]);
    });

    test('Samsung: verilmiş bildirim ve eksik pil ayarı görünür', () async {
      f.notifications.permissionGranted = true;
      f.device.status = battery('samsung', ignoring: false);
      final setup = f.build(isAndroid: true);

      expect(await setup.pendingSteps(), [
        PermissionStep.notifications,
        PermissionStep.battery,
      ]);
      expect(await setup.isGranted(PermissionStep.notifications), isTrue);
      expect(await setup.isGranted(PermissionStep.battery), isFalse);

      await setup.request(PermissionStep.battery);
      expect(f.device.opened, ['battery']);
      f.device.status = battery('samsung', ignoring: true);
      expect(await setup.isGranted(PermissionStep.battery), isTrue);
    });

    test('Xiaomi: otomatik başlatma ayrı satır, açılınca tamamlanır', () async {
      f.device.status = battery('xiaomi', ignoring: false);
      final setup = f.build(isAndroid: true);

      expect(await setup.pendingSteps(), [
        PermissionStep.notifications,
        PermissionStep.autostart,
        PermissionStep.battery,
      ]);
      expect(await setup.isGranted(PermissionStep.autostart), isFalse);
      await setup.request(PermissionStep.autostart);
      expect(f.device.opened, ['autostart']);
      expect(await setup.isGranted(PermissionStep.autostart), isTrue);
    });

    test('kapalı alarm izinleri sırayla ilgili ayarı açar', () async {
      f.exact.allowed = false;
      f.device.fullScreen = false;
      final setup = f.build(isAndroid: true);

      expect(await setup.pendingSteps(), contains(PermissionStep.alarms));
      expect(setup.opensSettings(PermissionStep.alarms), isTrue);
      await setup.request(PermissionStep.alarms);
      expect(f.notifications.exactAlarmSettingsOpened, 1);
      expect(f.device.opened, isEmpty);

      f.exact.allowed = true;
      expect(await setup.isGranted(PermissionStep.alarms), isFalse);
      await setup.request(PermissionStep.alarms);
      expect(f.device.opened, ['fullScreen']);
    });
  });

  test('eksik yoksa ekran açılmaz', () async {
    f.notifications.permissionGranted = true;
    expect(await f.build(isAndroid: true).pendingSteps(), isEmpty);
  });

  test('tamamlandıktan sonra bir daha açılmaz', () async {
    final setup = f.build(isAndroid: false);
    await setup.markDone();
    expect(await setup.pendingSteps(), isEmpty);
  });

  test('bekleyen alarm varsa ekran sonraki açılışa kalır', () async {
    await f.alarms.seedSession(
      MissionSession(alarmId: 'a', firedAt: DateTime(2026, 12, 22, 7)),
    );
    final setup = f.build(isAndroid: false);
    expect(await setup.pendingSteps(), isEmpty);

    await f.alarms.seedSession(null);
    expect(await setup.pendingSteps(), isNotEmpty);
  });

  test('Xiaomi grubu markadan tanınır', () {
    BatteryStatus status(String brand) => BatteryStatus(
      manufacturer: 'x',
      brand: brand,
      ignoringOptimizations: true,
    );
    expect(PermissionSetup.hasAutostart(status('poco')), isTrue);
    expect(PermissionSetup.hasAutostart(status('samsung')), isFalse);
  });
}
