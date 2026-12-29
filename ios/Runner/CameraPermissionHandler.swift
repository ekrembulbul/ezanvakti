import AVFoundation
import Flutter
import Foundation

/// QR görevinin kamera izni. Yanıtlar Dart'taki `CameraPermission` adlarıdır.
enum CameraPermissionHandler {
  static let channelName = "com.ekrembulbul.ezanvakti/camera_permission"

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: channelName, binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "status":
        result(name(for: AVCaptureDevice.authorizationStatus(for: .video)))
      case "request":
        // Tamamlanma bloğu ana kuyrukta gelmeyebilir; Flutter yanıtı orada ister.
        AVCaptureDevice.requestAccess(for: .video) { _ in
          DispatchQueue.main.async {
            result(name(for: AVCaptureDevice.authorizationStatus(for: .video)))
          }
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// iOS izni bir kez sorar: reddedilen ya da kısıtlanan izin yalnız
  /// Ayarlar'dan açılır.
  static func name(for status: AVAuthorizationStatus) -> String {
    switch status {
    case .authorized: return "granted"
    case .notDetermined: return "askable"
    default: return "blocked"
    }
  }
}
