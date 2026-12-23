import '../../../core/interfaces/alarm_service.dart';
import '../../../core/interfaces/local_storage.dart';
import '../../../core/interfaces/notification_service.dart';
import '../../../core/services/device_settings_service.dart';
import '../../../core/services/exact_alarm_service.dart';
import '../../alarms/domain/battery_advice.dart';

/// İlk açılış ekranındaki satırlar; sıra ekrandaki sıradır.
enum PermissionStep { notifications, alarms, autostart, battery }

/// Hatırlatmaların vaktinde gelmesi için gereken izin ve telefon ayarları.
///
/// Ekran bir kez gösterilir ([markDone]). Güncelleyen kullanıcı da eksiği
/// varsa bir kez görür: pil kısıtlamasından haberi olmayabilir.
class PermissionSetup {
  static const String doneKey = 'permission_setup_done';

  final LocalStorage storage;
  final NotificationService notificationService;
  final AlarmService alarmService;
  final ExactAlarmService exactAlarmService;
  final DeviceSettingsService device;
  final Future<void> Function() openAppSettings;
  final bool isAndroid;

  /// Sistem penceresi bir kez reddedildi; platform ikinciyi göstermeyebilir,
  /// bundan sonra uygulama ayarları açılır.
  final Set<PermissionStep> _denied = {};

  /// Xiaomi otomatik başlatmanın durumunu okutmuyor; ayar ekranı açılınca
  /// satır tamamlanmış sayılır.
  bool _autostartOpened = false;

  PermissionSetup({
    required this.storage,
    required this.notificationService,
    required this.alarmService,
    required this.exactAlarmService,
    required this.device,
    required this.openAppSettings,
    required this.isAndroid,
  });

  static bool hasAutostart(BatteryStatus status) {
    const brands = {'xiaomi', 'redmi', 'poco'};
    return brands.contains(status.manufacturer) ||
        brands.contains(status.brand);
  }

  /// Gösterilecek satırlar; ekran gerekmiyorsa boş.
  Future<List<PermissionStep>> pendingSteps() async {
    if (await storage.getSetting(doneKey) == 'true') return const [];
    // Uygulama bir alarm için açıldıysa araya girilmez, sonraki açılışa kalır.
    final sessions = await alarmService.getMissionSessions();
    if (sessions.any((session) => session.isPending)) return const [];

    final battery = await device.batteryStatus();
    final steps = [
      PermissionStep.notifications,
      // Android'de alarm izinleri çoğu telefonda açık gelir.
      if (isAndroid
          ? !await isGranted(PermissionStep.alarms)
          : await alarmService.isSupported())
        PermissionStep.alarms,
      if (isAndroid && hasAutostart(battery)) PermissionStep.autostart,
      if (isAndroid && BatteryAdvice.isRestricted(battery))
        PermissionStep.battery,
    ];
    for (final step in steps) {
      if (!await isGranted(step)) return steps;
    }
    return const [];
  }

  Future<bool> isGranted(PermissionStep step) async => switch (step) {
    PermissionStep.notifications =>
      await notificationService.isPermissionGranted(),
    PermissionStep.alarms =>
      isAndroid
          ? await exactAlarmService.isExactAlarmAllowed() &&
                await device.canUseFullScreenIntent()
          : await alarmService.isPermissionGranted(),
    PermissionStep.autostart => _autostartOpened,
    PermissionStep.battery =>
      (await device.batteryStatus()).ignoringOptimizations,
  };

  /// Düğme sistem penceresi yerine ayar ekranı mı açıyor?
  bool opensSettings(PermissionStep step) => switch (step) {
    PermissionStep.notifications => _denied.contains(step),
    PermissionStep.alarms => isAndroid || _denied.contains(step),
    PermissionStep.autostart || PermissionStep.battery => true,
  };

  /// İzni ister ya da ilgili ayarı açar. Ayardaki sonuç, uygulamaya dönünce
  /// [isGranted] ile okunur.
  Future<void> request(PermissionStep step) async {
    switch (step) {
      case PermissionStep.notifications:
        await _askOnce(step, notificationService.requestPermission);
      case PermissionStep.alarms when isAndroid:
        if (!await exactAlarmService.isExactAlarmAllowed()) {
          await notificationService.openExactAlarmSettings();
        } else {
          await device.openFullScreenIntentSettings();
        }
      case PermissionStep.alarms:
        await _askOnce(step, alarmService.requestPermission);
      case PermissionStep.autostart:
        await device.openAutostartSettings();
        _autostartOpened = true;
      case PermissionStep.battery:
        await device.openBatteryOptimizationList();
    }
  }

  Future<void> _askOnce(
    PermissionStep step,
    Future<bool> Function() ask,
  ) async {
    if (_denied.contains(step)) return openAppSettings();
    var granted = false;
    try {
      granted = await ask();
    } finally {
      if (!granted) _denied.add(step);
    }
  }

  Future<void> markDone() => storage.setSetting(doneKey, 'true');
}
