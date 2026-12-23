import 'package:ezanvakti/core/models/alarm.dart';
import 'package:ezanvakti/core/models/notification_setting.dart';
import 'package:ezanvakti/features/alarms/domain/alarm_scheduler.dart';
import 'package:ezanvakti/features/alarms/domain/alarms_manager.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';
import 'fakes/fake_alarm_service.dart';

class _UnsupportedAlarmService extends FakeAlarmService {
  @override
  Future<bool> isSupported() async => false;
}

void main() {
  late FakeStorage storage;
  late AlarmsManager manager;

  AlarmsManager managerWith(FakeAlarmService service) => AlarmsManager(
    scheduler: AlarmScheduler(alarmService: service, storage: storage),
  );

  setUp(() {
    storage = FakeStorage();
    manager = managerWith(FakeAlarmService());
  });

  test('ilk kurulumda her gün 07:00 için kapalı alarm gelir', () async {
    await manager.ensureDefaultSeeded();

    final alarm = (await manager.getAlarms()).single;
    expect(alarm.kind, AlarmKind.fixed);
    expect((alarm.hour, alarm.minute), (7, 0));
    expect(alarm.isActive, isFalse);
    expect(alarm.isOnce, isFalse);
    expect(alarm.weekdays, isEmpty);
  });

  test('kullanıcı silince geri gelmez', () async {
    await manager.ensureDefaultSeeded();
    await storage.deleteAlarm((await manager.getAlarms()).single.id);

    await manager.ensureDefaultSeeded();

    expect(await manager.getAlarms(), isEmpty);
  });

  test('güncelleyen kullanıcıya eklenmez', () async {
    await storage.markNotificationDefaultsInitialized();
    await manager.ensureDefaultSeeded();
    expect(await manager.getAlarms(), isEmpty);
  });

  test('bayrak öncesi bildirimi olan kuruluma eklenmez', () async {
    await storage.saveNotificationSettings(const [
      NotificationSetting(prayerType: PrayerType.fajr, isActive: true),
    ]);
    await manager.ensureDefaultSeeded();
    expect(await manager.getAlarms(), isEmpty);
  });

  test('zaten alarmı olan kuruluma eklenmez', () async {
    await storage.saveAlarm(const Alarm(id: 'x', kind: AlarmKind.fixed));
    await manager.ensureDefaultSeeded();
    expect((await manager.getAlarms()).single.id, 'x');
  });

  test('alarm desteklenmeyen sürümde eklenmez', () async {
    manager = managerWith(_UnsupportedAlarmService());
    await manager.ensureDefaultSeeded();
    expect(await manager.getAlarms(), isEmpty);
  });
}
