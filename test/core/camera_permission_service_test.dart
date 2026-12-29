import 'package:ezanvakti/core/services/camera_permission_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late String status;
  late String answer;
  late List<String> calls;
  late int settingsOpened;
  late CameraPermissionService service;

  setUp(() {
    status = 'askable';
    answer = 'granted';
    calls = [];
    settingsOpened = 0;
    service = CameraPermissionService(
      openAppSettings: () async => settingsOpened++,
    );
    messenger.setMockMethodCallHandler(CameraPermissionService.channel, (
      call,
    ) async {
      calls.add(call.method);
      return call.method == 'status' ? status : answer;
    });
  });
  tearDown(
    () => messenger.setMockMethodCallHandler(
      CameraPermissionService.channel,
      null,
    ),
  );

  test('Sorulabilen izin ayarlara gitmeden sorulur', () async {
    expect(await service.resolve(), CameraPermission.granted);
    expect(calls, ['status', 'request']);
    expect(settingsOpened, 0);
  });

  test('Kapali izin sorulmaz, ayarlar acilir', () async {
    status = 'blocked';

    expect(await service.resolve(), CameraPermission.blocked);
    expect(calls, ['status']);
    expect(settingsOpened, 1);
  });

  test('Android kalici retten sonra durum kapali kalir', () async {
    answer = 'blocked';
    await service.request();

    // Native taraf reddi "sorulabilir" diye bildiriyor.
    expect(await service.status(), CameraPermission.blocked);
    await service.resolve();
    expect(settingsOpened, 1);
  });

  test('Ayarlardan verilen izin kapali durumu siler', () async {
    answer = 'blocked';
    await service.request();
    status = 'granted';
    expect(await service.status(), CameraPermission.granted);

    status = 'askable';
    expect(await service.status(), CameraPermission.askable);
  });

  test('Native hata okuyucuyu kapatmaz', () async {
    messenger.setMockMethodCallHandler(
      CameraPermissionService.channel,
      (_) async => throw PlatformException(code: 'boom'),
    );
    expect(await service.status(), CameraPermission.granted);

    messenger.setMockMethodCallHandler(CameraPermissionService.channel, null);
    expect(await service.status(), CameraPermission.granted);
  });
}
