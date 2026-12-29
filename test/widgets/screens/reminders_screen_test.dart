import 'package:ezanvakti/core/models/mission_stop_event.dart';
import 'package:ezanvakti/core/di/service_locator.dart';
import 'package:ezanvakti/core/interfaces/alarm_service.dart';
import 'package:ezanvakti/core/interfaces/local_storage.dart';
import 'package:ezanvakti/core/interfaces/notification_service.dart';
import 'package:ezanvakti/core/models/alarm.dart';
import 'package:ezanvakti/core/models/alarm_mission.dart';
import 'package:ezanvakti/core/models/alarm_theme.dart';
import 'package:ezanvakti/core/models/mission_session.dart';
import 'package:ezanvakti/core/models/location.dart';
import 'package:ezanvakti/core/models/skipped_occurrence.dart';
import 'package:ezanvakti/core/models/notification_setting.dart';
import 'package:ezanvakti/core/models/prayer_time.dart';
import 'package:ezanvakti/core/providers/app_state.dart';
import 'package:ezanvakti/core/services/camera_permission_service.dart';
import 'package:ezanvakti/core/services/device_settings_service.dart';
import 'package:ezanvakti/core/services/exact_alarm_service.dart';
import 'package:ezanvakti/features/alarms/domain/alarm_scheduler.dart';
import 'package:ezanvakti/features/alarms/domain/alarms_manager.dart';
import 'package:ezanvakti/features/alarms/domain/mission_coordinator.dart';
import 'package:ezanvakti/presentation/screens/alarm_stop_screen.dart';
import 'package:ezanvakti/presentation/screens/mission_screen.dart';
import 'package:ezanvakti/presentation/widgets/reminders/snooze_countdown.dart';
import 'package:ezanvakti/features/notifications/domain/skip_manager.dart';
import 'package:ezanvakti/features/notifications/domain/notification_scheduler.dart';
import 'package:ezanvakti/features/notifications/domain/notification_settings_manager.dart';
import 'package:ezanvakti/presentation/screens/reminders_screen.dart';
import 'package:ezanvakti/presentation/screens/alarm_edit_screen.dart';
import 'package:ezanvakti/presentation/screens/notification_edit_screen.dart';
import 'package:ezanvakti/presentation/services/reminder_rescheduler.dart';
import 'package:ezanvakti/presentation/services/reminder_list_preferences.dart';
import 'package:ezanvakti/presentation/services/upcoming_resolver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'dart:async';

import '../../support/fakes.dart';
import '../../support/permission_fakes.dart';
import '../../alarms/fakes/fake_alarm_service.dart';
import '../theme_harness.dart';

class _StubAlarmService extends FakeAlarmService {
  @override
  Future<bool> isSupported() async => true;

  @override
  Future<bool> isPermissionGranted() async => true;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> cancelAllAlarms() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Stream<MissionStopEvent> get missionStops => const Stream.empty();

  @override
  Future<List<MissionStopEvent>> consumeMissionEvents({
    String? alarmId,
  }) async => const [];

  @override
  Future<void> beginMission(String alarmId, {DateTime? firedAt}) async {}

  @override
  Future<void> snoozeMission(
    String alarmId,
    int minutes, {
    DateTime? firedAt,
  }) async {}

  @override
  Future<void> completeMission(String alarmId, {DateTime? firedAt}) async {}

  @override
  Future<void> abortMission(String alarmId, {DateTime? firedAt}) async {}
}

/// Görev akışını gerçekten yürüten stub.
///
/// [_StubAlarmService] görev metotlarını boş geçiyor; görev ekranının
/// açıldığını doğrulayan test tam da o akışa bakıyor.
class _MissionStubService extends FakeAlarmService {
  @override
  Future<bool> isSupported() async => true;

  @override
  Future<bool> isPermissionGranted() async => true;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> cancelAllAlarms() async {}
}

/// AlarmKit olmayan cihaz (iOS < 26.1).
class _UnsupportedAlarmService extends _StubAlarmService {
  @override
  Future<bool> isSupported() async => false;
}

/// Planlamayı askıda tutan bildirim servisi.
///
/// Silme geri bildiriminin planlamayı beklemediğini doğrulamak için gerekli:
/// gerçek cihazda yavaş olan adım tam olarak budur.
class _BlockingNotificationService extends FakeNotificationService {
  final Completer<void> gate = Completer<void>();

  @override
  Future<void> cancelAllNotifications() async {
    await gate.future;
    await super.cancelAllNotifications();
  }
}

class _FailingNotificationService extends FakeNotificationService {
  @override
  Future<void> cancelAllNotifications() async =>
      throw StateError('Notification service unavailable');
}

class _FailingCancellationService extends FakeAlarmService {
  bool fails = true;
  int attempts = 0;
  @override
  Future<void> cancelAlarm(String id) async {
    attempts++;
    if (fails) throw StateError('Native cancellation failed');
    await super.cancelAlarm(id);
  }
}

class _FailingAlarmService extends FakeAlarmService {
  @override
  Future<void> scheduleAlarm({
    required String id,
    required DateTime scheduledTime,
    required String label,
    required String soundId,
    required bool vibrate,
    required bool snoozeEnabled,
    required int snoozeMinutes,
    required AlarmTheme theme,
    required AlarmMission mission,
    required int missionLevel,
    required Map<String, dynamic> chainConfig,
    List<int> repeatWeekdays = const [],
  }) async => throw StateError('Alarm service unavailable');
}

void main() {
  const sahur = Alarm(
    id: 'sahur',
    kind: AlarmKind.fixed,
    label: 'Sahur',
    hour: 6,
    minute: 30,
  );

  late FakeStorage storage;
  late AppState appState;
  late FakeCameraPermission camera;

  void register({
    FakeNotificationService? notifications,
    AlarmService? alarms,
  }) {
    final notificationService = notifications ?? FakeNotificationService();
    final locator = ServiceLocator();
    final alarmService = alarms ?? _StubAlarmService();
    final alarmScheduler = AlarmScheduler(
      alarmService: alarmService,
      storage: storage,
    );

    locator.register<LocalStorage>(storage);
    locator.register<NotificationService>(notificationService);
    locator.register<ExactAlarmService>(ExactAlarmService());
    locator.register<DeviceSettingsService>(
      DeviceSettingsService(isAndroid: false),
    );
    camera = FakeCameraPermission();
    locator.register<CameraPermissionService>(camera);
    locator.register<AlarmService>(alarmService);
    locator.register<AlarmsManager>(AlarmsManager(scheduler: alarmScheduler));
    locator.register<SkipManager>(SkipManager(storage: storage));
    locator.register<AlarmScheduler>(alarmScheduler);
    locator.register<MissionCoordinator>(
      MissionCoordinator(alarmService: alarmService, storage: storage),
    );
    locator.register<NotificationSettingsManager>(
      NotificationSettingsManager(storage: storage),
    );
    locator.register<ReminderRescheduler>(
      ReminderRescheduler(
        notificationScheduler: NotificationScheduler(
          notificationService: notificationService,
          storage: storage,
        ),
        alarmScheduler: alarmScheduler,
      ),
    );
  }

  setUp(() async {
    storage = FakeStorage();
    await storage.init();
    appState = AppState();
    register();
  });

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      wrapWithTheme(const RemindersScreen(), appState: appState),
    );
    await tester.pumpAndSettle();
  }

  /// Ekran Alarmlar ile açılır; bildirim testleri segmenti kendisi çevirir.
  Future<void> pumpNotifications(WidgetTester tester) async {
    await pump(tester);
    await tester.tap(find.text('Bildirimler'));
    await tester.pumpAndSettle();
  }

  /// Satıra basılı tutup açılan menüden "Sil"e basar; kaydırarak silme
  /// kaldırıldı (spec 2026-09-28 §3.3).
  Future<void> deleteByLongPress(WidgetTester tester, Finder row) async {
    await tester.longPress(row);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sil'));
    await tester.pumpAndSettle();
  }

  for (final alarmFails in [true, false]) {
    testWidgets(
      'Bildirim hatasında alarm durum uyarısı yenilenir (alarmFails=$alarmFails)',
      (tester) async {
        register(
          notifications: _FailingNotificationService(),
          alarms: alarmFails ? _FailingAlarmService() : FakeAlarmService(),
        );
        await storage.saveAlarm(sahur);
        if (!alarmFails) {
          await storage.saveAlarmScheduleFailures({
            'sahur': 'Previous failure',
          });
        }
        appState.setAlarms(const [sahur]);
        appState.setActiveLocation(
          const Location(
            id: 'test',
            province: 'Test',
            district: 'Test',
            latitude: 0,
            longitude: 0,
          ),
        );
        final date = DateTime.now().add(const Duration(days: 1));
        DateTime at(int hour) =>
            DateTime(date.year, date.month, date.day, hour);
        appState.setPrayerTimes([
          PrayerTime(
            date: at(0),
            fajr: at(5),
            sunrise: at(6),
            dhuhr: at(13),
            asr: at(16),
            maghrib: at(19),
            isha: at(21),
          ),
        ]);
        await pump(tester);
        await tester.tap(find.text('Alarmlar'));
        await tester.pumpAndSettle();
        final warning = find.textContaining('Kurulamadı');
        expect(warning, alarmFails ? findsNothing : findsOneWidget);
        // İki toggle tek planlamada birleşir; alarm yeniden açık ve kurulmuş olmalı.
        await tester.tap(find.byType(Switch));
        await tester.pump();
        await tester.tap(find.byType(Switch));
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pumpAndSettle();
        expect(warning, alarmFails ? findsOneWidget : findsNothing);
      },
    );
  }

  testWidgets(
    'Ekran Alarmlar ile acilir; Bildirimlere gecince alarm gizlenir',
    (tester) async {
      appState.setAlarms(const [sahur]);
      await pump(tester);

      expect(find.textContaining('06:30'), findsOneWidget);

      await tester.tap(find.text('Bildirimler'));
      await tester.pumpAndSettle();

      expect(find.textContaining('06:30'), findsNothing);
    },
  );

  testWidgets(
    'Alarm sırası sürüklenir, yeniden açılınca korunur ve planlamayı değiştirmez',
    (tester) async {
      const later = Alarm(
        id: 'later',
        kind: AlarmKind.fixed,
        label: 'İkinci',
        hour: 8,
        minute: 15,
      );
      final notifications = FakeNotificationService();
      register(notifications: notifications);
      appState.setAlarms(const [sahur, later]);
      await pump(tester);
      await tester.tap(find.text('Alarmlar'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('reminder_sort_menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sırayı düzenle'));
      await tester.pumpAndSettle();
      final handle = find.byKey(const ValueKey('reminder-drag-0'));
      expect(handle, findsOneWidget);
      await tester.timedDrag(
        handle,
        const Offset(0, 220),
        const Duration(milliseconds: 600),
      );
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.textContaining('08:15')).dy,
        lessThan(tester.getTopLeft(find.textContaining('06:30')).dy),
      );
      final preferences = await ReminderListPreferencesStore(
        storage: storage,
      ).load(ReminderListKind.alarms);
      expect(preferences.customOrder, ['later', 'sahur']);
      expect(notifications.cancelAllCount, 0);

      await tester.pumpWidget(const SizedBox());
      await pump(tester);
      await tester.tap(find.text('Alarmlar'));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.textContaining('08:15')).dy,
        lessThan(tester.getTopLeft(find.textContaining('06:30')).dy),
      );
    },
  );

  testWidgets(
    'Bildirim özel sırası otomatik ad sıralaması sonrasında korunur',
    (tester) async {
      const morning = NotificationSetting(
        prayerType: PrayerType.fajr,
        isActive: true,
        label: 'A hazırlık',
      );
      const noon = NotificationSetting(
        prayerType: PrayerType.dhuhr,
        isActive: true,
        label: 'Z hazırlık',
      );
      appState.setNotificationSettings(const [morning, noon]);
      await pumpNotifications(tester);
      await tester.tap(find.byKey(const Key('reminder_sort_menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sırayı düzenle'));
      await tester.pumpAndSettle();
      await tester.timedDrag(
        find.byKey(const ValueKey('reminder-drag-0')),
        const Offset(0, 160),
        const Duration(milliseconds: 600),
      );
      await tester.pumpAndSettle();
      final preferences = await ReminderListPreferencesStore(
        storage: storage,
      ).load(ReminderListKind.notifications);
      expect(preferences.customOrder, [
        notificationKey(noon),
        notificationKey(morning),
      ]);

      await tester.tap(find.byKey(const Key('reminder_reorder_done')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('reminder_sort_menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('reminder-sort-name')));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.textContaining('A hazırlık')).dy,
        lessThan(tester.getTopLeft(find.textContaining('Z hazırlık')).dy),
      );
      await tester.tap(find.byKey(const Key('reminder_sort_menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('reminder-sort-custom')));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.textContaining('Z hazırlık')).dy,
        lessThan(tester.getTopLeft(find.textContaining('A hazırlık')).dy),
      );
    },
  );

  testWidgets('Alarm silinince AppState tazelenir', (tester) async {
    // LocalStorage tek tek kaydeder; toplu saveAlarms yok.
    await storage.saveAlarm(sahur);
    appState.setAlarms(const [sahur]);
    await pump(tester);

    await tester.tap(find.text('Alarmlar'));
    await tester.pumpAndSettle();

    // Onay sorulmuyor; menüdeki "Sil" doğrudan siliyor.
    await deleteByLongPress(tester, find.textContaining('06:30'));

    expect(
      appState.alarms,
      isEmpty,
      reason:
          'Mutasyon sonrasi AppState tazelenmezse ana ekrandaki SIRADAKI '
          'karti bayat alarm gosterir',
    );
  });

  testWidgets('Native deletion failure stays recoverable through retry', (
    tester,
  ) async {
    final native = _FailingCancellationService();
    register(alarms: native);
    await storage.saveAlarm(sahur);
    appState.setAlarms(const [sahur]);
    await pump(tester);
    await tester.tap(find.text('Alarmlar'));
    await tester.pumpAndSettle();
    await deleteByLongPress(tester, find.textContaining('06:30'));
    expect(tester.takeException(), isNull);
    expect(native.attempts, 1);
    expect(find.byType(SnackBarAction), findsOneWidget);
    native.fails = false;
    await tester.tap(find.byType(SnackBarAction));
    await tester.pumpAndSettle();
    expect(native.attempts, 2);
    expect(native.cancelled, contains(sahur.id));
    expect(await storage.getAlarms(), isEmpty);
  });

  testWidgets(
    'Uzun basma kopyayı düzenlemeye açar, kaydetmeden kayıt oluşmaz',
    (tester) async {
      await storage.saveAlarm(sahur);
      appState.setAlarms(const [sahur]);
      await pump(tester);
      await tester.tap(find.text('Alarmlar'));
      await tester.pumpAndSettle();

      await tester.longPress(find.textContaining('06:30'));
      await tester.pumpAndSettle();
      expect(find.text('Kopyala'), findsOneWidget);
      await tester.tap(find.text('Kopyala'));
      await tester.pumpAndSettle();

      final draft = tester
          .widget<AlarmEditScreen>(find.byType(AlarmEditScreen))
          .alarm!;
      expect(draft.id, isNot(sahur.id));
      expect(
        tester.widget<AlarmEditScreen>(find.byType(AlarmEditScreen)).onDelete,
        isNull,
        reason: 'kopya henüz kayıtlı değil; silme düğmesi çizilmez',
      );
      expect(draft.label, 'Sahur (kopya)');
      expect(draft.hour, 6);
      expect(draft.minute, 30);
      expect(await storage.getAlarms(), [sahur]);

      Navigator.of(tester.element(find.byType(AlarmEditScreen))).pop();
      await tester.pumpAndSettle();
      expect(appState.alarms, [sahur]);
      expect(await storage.getAlarms(), [sahur]);
    },
  );

  group('QR alarmının kamera izni', () {
    const cameraText =
        'Kamera izni kapalı. QR görevli alarm çaldığında kod okutulamaz.';
    final qrAlarm = sahur.copyWith(
      mission: AlarmMission.qr,
      qrPayload: 'mutfak-kapisi',
    );

    Future<void> saveCopyOf(WidgetTester tester, Alarm alarm) async {
      await storage.saveAlarm(alarm);
      appState.setAlarms([alarm]);
      await pump(tester);
      await tester.longPress(find.textContaining('06:30'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kopyala'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kaydet'));
      await tester.pumpAndSettle();
    }

    testWidgets('Kaydederken istenir; ret alarmı düşürmez, bant kalır', (
      tester,
    ) async {
      camera
        ..current = CameraPermission.askable
        ..answer = CameraPermission.blocked;
      await saveCopyOf(tester, qrAlarm);

      expect(camera.requests, 1);
      expect(await storage.getAlarms(), hasLength(2));
      expect(find.text(cameraText), findsOneWidget);
      expect(find.text('Ayarı aç'), findsOneWidget);
    });

    testWidgets('QR görevi yoksa istenmez, bant çizilmez', (tester) async {
      camera.current = CameraPermission.askable;
      await saveCopyOf(tester, sahur);

      expect(camera.requests, 0);
      expect(find.text(cameraText), findsNothing);
    });

    testWidgets('Banttan verilen izin bandı kaldırır', (tester) async {
      camera.current = CameraPermission.askable;
      appState.setAlarms([qrAlarm]);
      await pump(tester);

      await tester.tap(find.text('İzin ver'));
      await tester.pumpAndSettle();
      expect(find.text(cameraText), findsNothing);
    });

    testWidgets('Kapalı QR alarmı için bant çizilmez', (tester) async {
      camera.current = CameraPermission.blocked;
      appState.setAlarms([qrAlarm.copyWith(isActive: false)]);
      await pump(tester);

      expect(find.text(cameraText), findsNothing);
    });
  });

  testWidgets('Kopyayı kaydetmek özgün alarmı koruyarak ikinci alarm ekler', (
    tester,
  ) async {
    await storage.saveAlarm(sahur);
    appState.setAlarms(const [sahur]);
    await pump(tester);
    await tester.tap(find.text('Alarmlar'));
    await tester.pumpAndSettle();
    await tester.longPress(find.textContaining('06:30'));
    await tester.pumpAndSettle();
    expect(find.text('Kopyala'), findsOneWidget);
    await tester.tap(find.text('Kopyala'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();

    expect(appState.alarms, hasLength(2));
    expect(appState.alarms, contains(sahur));
    final copy = appState.alarms.singleWhere((alarm) => alarm.id != sahur.id);
    expect(copy.label, 'Sahur (kopya)');
    expect(copy.hour, 6);
    expect(copy.minute, 30);
    expect(await storage.getAlarms(), hasLength(2));
  });

  testWidgets('Silinen alarm "Geri al" ile geri gelir', (tester) async {
    await storage.saveAlarm(sahur);
    appState.setAlarms(const [sahur]);
    await pump(tester);

    await tester.tap(find.text('Alarmlar'));
    await tester.pumpAndSettle();

    await deleteByLongPress(tester, find.textContaining('06:30'));
    expect(appState.alarms, isEmpty);

    await tester.tap(find.text('Geri al'));
    await tester.pumpAndSettle();

    expect(appState.alarms.map((a) => a.id), [sahur.id]);
  });

  testWidgets(
    'Kayıtlı alarmın "Alarmı sil" düğmesi ekranı kapatır, "Geri al" geri getirir',
    (tester) async {
      await storage.saveAlarm(sahur);
      appState.setAlarms(const [sahur]);
      await pump(tester);
      await tester.tap(find.text('Alarmlar'));
      await tester.pumpAndSettle();

      // Yeni alarmda silinecek kayıt yok.
      await tester.tap(find.byKey(const Key('add_reminder_button')));
      await tester.pumpAndSettle();
      expect(
        tester.widget<AlarmEditScreen>(find.byType(AlarmEditScreen)).onDelete,
        isNull,
      );
      Navigator.of(tester.element(find.byType(AlarmEditScreen))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.textContaining('06:30'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Alarmı sil'),
        300,
        scrollable: find
            .descendant(
              of: find.byType(AlarmEditScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(find.text('Alarmı sil'));
      await tester.pumpAndSettle();

      expect(find.byType(AlarmEditScreen), findsNothing);
      expect(appState.alarms, isEmpty);
      expect(await storage.getAlarms(), isEmpty);

      await tester.tap(find.text('Geri al'));
      await tester.pumpAndSettle();
      expect(appState.alarms.map((a) => a.id), [sahur.id]);
    },
  );

  testWidgets('Bildirim silinince AppState tazelenir', (tester) async {
    const dhuhr = NotificationSetting(
      prayerType: PrayerType.dhuhr,
      isActive: true,
      minutesBefore: 0,
    );
    await storage.saveNotificationSettings(const [dhuhr]);
    appState.setNotificationSettings(const [dhuhr]);
    await pumpNotifications(tester);

    // Onay sorulmuyor; menüdeki "Sil" doğrudan siliyor.
    await deleteByLongPress(tester, find.text('Öğle · Tam vaktinde'));

    expect(
      appState.notificationSettings,
      isEmpty,
      reason:
          'NotificationSettingsScreen hic pop(true) yapmadigi icin bu tazeleme '
          'eskiden hic calismiyordu',
    );

    await tester.tap(find.text('Geri al'));
    await tester.pumpAndSettle();

    expect(
      appState.notificationSettings.map((s) => s.prayerType),
      [PrayerType.dhuhr],
      reason: 'Silme onaysiz oldugu icin geri alma calismak zorunda',
    );
  });

  testWidgets(
    'Mevcut bildirimin "Bildirimi sil" düğmesi ekranı kapatır, "Geri al" geri getirir',
    (tester) async {
      const dhuhr = NotificationSetting(
        prayerType: PrayerType.dhuhr,
        isActive: true,
        minutesBefore: 0,
      );
      await storage.saveNotificationSettings(const [dhuhr]);
      appState.setNotificationSettings(const [dhuhr]);
      await pumpNotifications(tester);

      // Yeni bildirimde silinecek kayıt yok.
      await tester.tap(find.byKey(const Key('add_reminder_button')));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<NotificationEditScreen>(find.byType(NotificationEditScreen))
            .onDelete,
        isNull,
      );
      Navigator.of(tester.element(find.byType(NotificationEditScreen))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Öğle · Tam vaktinde'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Bildirimi sil'),
        300,
        scrollable: find
            .descendant(
              of: find.byType(NotificationEditScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(find.text('Bildirimi sil'));
      await tester.pumpAndSettle();

      expect(find.byType(NotificationEditScreen), findsNothing);
      expect(appState.notificationSettings, isEmpty);

      await tester.tap(find.text('Geri al'));
      await tester.pumpAndSettle();
      expect(appState.notificationSettings.map((s) => s.prayerType), [
        PrayerType.dhuhr,
      ]);
    },
  );

  testWidgets(
    'Ana sayfada atlanan Cuma bildirimi listede aynı örnekten geri açılır',
    (tester) async {
      final now = DateTime.now();
      final daysUntilFriday = (DateTime.friday - now.weekday + 7) % 7;
      final date = now.add(
        Duration(days: daysUntilFriday == 0 ? 7 : daysUntilFriday),
      );
      DateTime at(int hour, int minute) =>
          DateTime(date.year, date.month, date.day, hour, minute);
      final day = PrayerTime(
        date: at(0, 0),
        fajr: at(5, 0),
        sunrise: at(6, 30),
        dhuhr: at(13, 0),
        asr: at(16, 30),
        maghrib: at(20, 0),
        isha: at(21, 30),
      );
      final setting = NotificationSetting(
        prayerType: PrayerType.dhuhr,
        isActive: true,
        minutesBefore: 45,
        weekdays: const {DateTime.friday},
        label: 'Cuma namazı',
      );
      final skip = notificationOccurrence((
        setting: setting,
        prayerDate: day.date,
        time: at(12, 15),
      ));
      await storage.saveNotificationSettings([setting]);
      await storage.saveSkippedOccurrences([skip]);
      appState.setNotificationSettings([setting]);
      appState.setPrayerTimes([day]);
      appState.setSkips({skip});
      await pumpNotifications(tester);
      expect(find.textContaining('Cuma namazı'), findsOneWidget);
      expect(find.textContaining('12:15'), findsOneWidget);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);
      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();
      expect(appState.skips, isEmpty);
      expect(await storage.getSkippedOccurrences(), isEmpty);
    },
  );

  testWidgets('"Geri al" planlamayi beklemeden hemen gorunur', (tester) async {
    final blocking = _BlockingNotificationService();
    register(notifications: blocking);

    await storage.saveAlarm(sahur);
    appState.setAlarms(const [sahur]);
    await pump(tester);

    await tester.tap(find.text('Alarmlar'));
    await tester.pumpAndSettle();

    await deleteByLongPress(tester, find.textContaining('06:30'));

    expect(
      find.text('Geri al'),
      findsOneWidget,
      reason:
          'Planlama saniyeler surebiliyor; geri bildirim onun arkasinda '
          'beklerse kullanici satir kayboldugundan cok sonra gorur',
    );

    // Planlama beklemesi dolsun; askidaki timer test sonunda kalmasin.
    await tester.pump(const Duration(milliseconds: 600));
    blocking.gate.complete();
    await tester.pumpAndSettle();
  });

  testWidgets('Alarm kapatilinca "Yalnizca bu sefer" teklif edilir', (
    tester,
  ) async {
    await storage.saveAlarm(sahur);
    appState.setAlarms(const [sahur]);
    await pump(tester);

    await tester.tap(find.text('Alarmlar'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(appState.alarms.single.isActive, isFalse, reason: 'once kapanir');
    expect(find.text('Yalnızca bu sefer'), findsOneWidget);

    await tester.tap(find.text('Yalnızca bu sefer'));
    await tester.pumpAndSettle();

    expect(
      appState.alarms.single.isActive,
      isTrue,
      reason: 'tek seferlik atlama kalici kapatma degil; alarm geri acilir',
    );
    expect(
      appState.skips,
      hasLength(1),
      reason: 'yalnizca siradaki calis atlanir',
    );
    expect(appState.skips.single.kind, SkipKind.alarm);
    expect(appState.skips.single.reference, sahur.id);
  });

  testWidgets(
    '"Sıradaki çalışa göre" sıralamada "Yalnızca bu sefer" alarmı en üste taşımaz',
    (tester) async {
      // Saatler şimdiden türetilir: alfa her zaman betadan önce çalar ve
      // alfanın bir sonraki gerçek çalışı (ertesi gün) betadan sonraya düşer.
      final now = DateTime.now();
      final alfaAt = now.add(const Duration(hours: 2));
      final betaAt = now.add(const Duration(hours: 3));
      final alfa = Alarm(
        id: 'alfa',
        kind: AlarmKind.fixed,
        label: 'Alfa',
        hour: alfaAt.hour,
        minute: alfaAt.minute,
      );
      final beta = Alarm(
        id: 'beta',
        kind: AlarmKind.fixed,
        label: 'Beta',
        hour: betaAt.hour,
        minute: betaAt.minute,
      );
      await storage.saveAlarm(alfa);
      await storage.saveAlarm(beta);
      appState.setAlarms([alfa, beta]);
      await ReminderListPreferencesStore(storage: storage).save(
        ReminderListKind.alarms,
        const ReminderListPreferences(sortMode: ReminderSortMode.nextFire),
      );
      await pump(tester);

      double top(String label) => tester.getTopLeft(find.text(label)).dy;
      expect(top('Alfa'), lessThan(top('Beta')), reason: 'önce alfa çalar');

      await tester.tap(find.byType(Switch).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Yalnızca bu sefer'));
      await tester.pumpAndSettle();

      expect(appState.skips, hasLength(1));
      expect(
        top('Beta'),
        lessThan(top('Alfa')),
        reason: 'alfanın sıradaki gerçek çalışı ertesi gün; beta önce çalar',
      );
    },
  );

  group('Tek seferlik alarm', () {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    final once = sahur.copyWith(
      isOnce: true,
      onceDate: DateTime(tomorrow.year, tomorrow.month, tomorrow.day),
    );

    testWidgets('Kapatilinca "Yalnizca bu sefer" teklif edilmez, dogrudan '
        'kapanir', (tester) async {
      await storage.saveAlarm(once);
      appState.setAlarms([once]);
      await pump(tester);

      await tester.tap(find.text('Alarmlar'));
      await tester.pumpAndSettle();
      expect(find.text('Bir kez'), findsOneWidget);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      expect(appState.alarms.single.isActive, isFalse);
      expect(find.text('Alarm kapatıldı'), findsOneWidget);
      expect(find.text('Yalnızca bu sefer'), findsNothing);
      expect(appState.skips, isEmpty);

      // Çubuk kendi süresinde kalksın; askıda timer kalmasın.
      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(milliseconds: 750));
    });

    testWidgets('Yeniden acilinca hedef gun yeniden hesaplanir', (
      tester,
    ) async {
      final closed = once.copyWith(
        isActive: false,
        onceDate: DateTime(2020, 1, 1),
      );
      await storage.saveAlarm(closed);
      appState.setAlarms([closed]);
      await pump(tester);

      await tester.tap(find.text('Alarmlar'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      final now = DateTime.now();
      final todayFire = DateTime(now.year, now.month, now.day, 6, 30);
      final expected = todayFire.isAfter(now)
          ? DateTime(now.year, now.month, now.day)
          : DateTime(now.year, now.month, now.day + 1);
      final reopened = appState.alarms.single;
      expect(reopened.isActive, isTrue);
      expect(reopened.onceDate, expected);
    });
  });

  testWidgets('Kapatma cubugu dokunulmazsa kendiliginden kalkar', (
    tester,
  ) async {
    await storage.saveAlarm(sahur);
    appState.setAlarms(const [sahur]);
    await pump(tester);

    await tester.tap(find.text('Alarmlar'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('Yalnızca bu sefer'), findsOneWidget);

    // Sure + cikis animasyonu.
    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(milliseconds: 750));

    expect(
      find.text('Yalnızca bu sefer'),
      findsNothing,
      reason:
          "Eylemli snackbar Flutter'da varsayilan olarak kalici; kullanici "
          'dokunmazsa cubuk hic kapanmiyordu',
    );
  });

  group('Ertelenmis gorevli alarm', () {
    const gatedAlarm = Alarm(
      id: 'sahur',
      kind: AlarmKind.fixed,
      label: 'Sahur',
      hour: 6,
      minute: 30,
      mission: AlarmMission.math,
      missionLevel: 1,
      snoozeEnabled: true,
      snoozeMinutes: 5,
      maxSnoozes: 2,
    );

    /// Rozet saniyede bir yeniden ciziyor; `pumpAndSettle` hic durulmaz.
    Future<void> settle(WidgetTester tester, {int frames = 12}) async {
      for (var i = 0; i < frames; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    testWidgets('Satirda rozet var, anahtar yok; dokununca ara ekran, '
        'Gorevi yap goreve gecer', (tester) async {
      tester.view.physicalSize = const Size(1206, 2622);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);

      final alarmService = _MissionStubService();
      register(alarms: alarmService);
      await storage.saveAlarm(gatedAlarm);
      final firedAt = DateTime.now();
      final session = MissionSession(
        alarmId: gatedAlarm.id,
        firedAt: firedAt,
        snoozedUntil: firedAt.add(const Duration(minutes: 8)),
        chainDeadlineAt: firedAt.add(const Duration(minutes: 60)),
      );
      await alarmService.seedSession(session);
      appState.setAlarms(const [gatedAlarm]);
      appState.setMissionSessions([session]);

      await pump(tester);
      await tester.tap(find.text('Alarmlar'));
      await settle(tester);

      // Anahtar yerine rozet (spec 2026-09-22 D2/D6).
      expect(find.byKey(kSnoozeCountdownKey), findsOneWidget);
      expect(find.byType(Switch), findsNothing);

      await tester.tap(find.byKey(kSnoozeCountdownKey));
      await settle(tester);

      expect(find.byType(AlarmStopScreen), findsOneWidget);
      expect(find.text('ALARM ERTELENDİ'), findsOneWidget);

      await tester.tap(find.byKey(kStopPrimaryKey));
      await settle(tester, frames: 30);

      expect(find.byType(MissionScreen), findsOneWidget);
      expect(alarmService.begun, [gatedAlarm.id]);
    });
  });

  group('AlarmKit olmayan cihaz', () {
    testWidgets('Alarmlar sekmesi bilgi karti gosterir, liste ve anahtar yok', (
      tester,
    ) async {
      register(alarms: _UnsupportedAlarmService());
      await storage.saveAlarm(sahur);
      appState.setAlarms(const [sahur]);

      await pump(tester);
      await tester.tap(find.text('Alarmlar'));
      await tester.pumpAndSettle();

      expect(find.textContaining('26.1'), findsOneWidget);
      expect(find.byType(Switch), findsNothing);
      expect(find.textContaining('06:30'), findsNothing);
      expect(find.text('1 kayıtlı alarm korunuyor.'), findsOneWidget);
    });

    testWidgets('Alarmlar sekmesinde ekle dugmesi yok; Bildirimlerde var', (
      tester,
    ) async {
      register(alarms: _UnsupportedAlarmService());
      await pump(tester);

      expect(
        find.byIcon(Icons.add_rounded),
        findsNothing,
        reason: 'calmayacak alarm kurdurulmaz; ekle dugmesi de kapali',
      );
      await tester.tap(find.text('Bildirimler'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.add_rounded), findsOneWidget);
    });
  });

  testWidgets(
    'Ekran acilisinda alarmlar AppState bos olsa da depodan yuklenir',
    (tester) async {
      // Ana ekran alarmlari vakit istegiyle birlikte yukluyordu; ag yavassa
      // Hatirlaticilar sekmesi bos gorunuyordu. Ekran kendi verisini tazeler.
      await storage.saveAlarm(sahur);
      appState.setAlarms(const []);

      await pump(tester);
      await tester.tap(find.text('Alarmlar'));
      await tester.pumpAndSettle();

      expect(find.textContaining('06:30'), findsOneWidget);
    },
  );
}
