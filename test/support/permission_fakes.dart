import 'package:ezanvakti/core/services/device_settings_service.dart';
import 'package:ezanvakti/core/services/exact_alarm_service.dart';
import 'package:ezanvakti/features/permissions/domain/permission_setup.dart';

import '../alarms/fakes/fake_alarm_service.dart';
import 'fakes.dart';

BatteryStatus battery(String brand, {required bool ignoring}) => BatteryStatus(
  manufacturer: brand,
  brand: brand,
  ignoringOptimizations: ignoring,
);

class PermissionAlarmService extends FakeAlarmService {
  bool granted = false;

  @override
  Future<bool> isPermissionGranted() async => granted;

  @override
  Future<bool> requestPermission() async => granted;
}

class PermissionNotificationService extends FakeNotificationService {
  int exactAlarmSettingsOpened = 0;

  @override
  Future<void> openExactAlarmSettings() async => exactAlarmSettingsOpened++;
}

class PermissionExactAlarmService extends ExactAlarmService {
  bool allowed = true;

  @override
  Future<bool> isExactAlarmAllowed() async => allowed;
}

class PermissionDevice extends DeviceSettingsService {
  PermissionDevice() : super(isAndroid: true);

  BatteryStatus status = BatteryStatus.unknown;
  bool fullScreen = true;
  final opened = <String>[];

  @override
  Future<BatteryStatus> batteryStatus() async => status;

  @override
  Future<bool> canUseFullScreenIntent() async => fullScreen;

  @override
  Future<void> openFullScreenIntentSettings() async => opened.add('fullScreen');

  @override
  Future<void> openAutostartSettings() async => opened.add('autostart');

  @override
  Future<void> openBatteryOptimizationList() async => opened.add('battery');
}

/// Hiçbir izni verilmemiş, pil kısıtlaması olmayan telefon.
class PermissionFixture {
  final storage = FakeStorage();
  final alarms = PermissionAlarmService();
  final notifications = PermissionNotificationService()
    ..permissionGranted = false;
  final exact = PermissionExactAlarmService();
  final device = PermissionDevice();
  int appSettingsOpened = 0;

  PermissionSetup build({required bool isAndroid}) => PermissionSetup(
    storage: storage,
    notificationService: notifications,
    alarmService: alarms,
    exactAlarmService: exact,
    device: device,
    openAppSettings: () async => appSettingsOpened++,
    isAndroid: isAndroid,
  );
}
