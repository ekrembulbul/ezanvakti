import 'package:flutter/services.dart';

import '../utils/app_logger.dart';

enum CameraPermission {
  granted,

  /// Sistem penceresi gösterilebilir.
  askable,

  /// Sistem bir daha sormuyor; izin yalnız uygulama ayarlarından açılır.
  blocked,
}

/// QR görevinin kamera izni.
///
/// Okuyucu eklentisi izni kendisi de ister ama durumu dışarı vermez ve ret
/// sonrası yol göstermez: iOS bir kez reddedilen izni yeniden sormadığı için
/// kullanıcı alarm çalarken çıkışsız kalıyordu. Durum bu yüzden native'den
/// ayrıca okunur; alarm kaydedilirken de sorulabilir.
class CameraPermissionService {
  static const MethodChannel channel = MethodChannel(
    'com.ekrembulbul.ezanvakti/camera_permission',
  );

  final Future<void> Function() openAppSettings;
  final AppLogger _logger;

  /// Android izin verilmemişken "sorulabilir" ile "kalıcı ret"i ayırmıyor;
  /// ayrım ancak bir istekten sonra belli olur ve burada tutulur.
  bool _blocked = false;

  CameraPermissionService({required this.openAppSettings, AppLogger? logger})
    : _logger = logger ?? AppLogger();

  Future<CameraPermission> status() async {
    final status = await _invoke('status');
    if (status == CameraPermission.granted) _blocked = false;
    return status == CameraPermission.askable && _blocked
        ? CameraPermission.blocked
        : status;
  }

  /// Sistem penceresini açar; sistem sormuyorsa sonuç hemen döner.
  Future<CameraPermission> request() async {
    final result = await _invoke('request');
    _blocked = result == CameraPermission.blocked;
    return result;
  }

  /// İzin düğmesinin işi: sorulabiliyorsa sorar, yoksa ayarları açar.
  Future<CameraPermission> resolve() async {
    final before = await status();
    if (before == CameraPermission.granted) return before;
    if (before == CameraPermission.askable) return request();
    await openAppSettings();
    return before;
  }

  /// Durum okunamazsa [CameraPermission.granted] döner: okuyucu açılır ve
  /// eklenti izni kendi akışıyla ister. Yanlış bir "izin kapalı" ekranı,
  /// çalan alarmı kapatmanın tek yolunu kapatırdı.
  Future<CameraPermission> _invoke(String method) async {
    try {
      final name = await channel.invokeMethod<String>(method);
      final value = CameraPermission.values.asNameMap()[name];
      if (value != null) return value;
      _logger.warning('Camera permission value unknown ($method)', name);
    } on PlatformException catch (error) {
      _logger.warning('Camera permission failed ($method)', error.code);
    } on MissingPluginException catch (error) {
      _logger.warning('Camera permission channel missing ($method)', error);
    }
    return CameraPermission.granted;
  }
}
