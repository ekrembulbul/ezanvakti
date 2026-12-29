import 'package:flutter/material.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/services/camera_permission_service.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/tokens_context.dart';
import '../../../l10n/l10n_extensions.dart';
import 'mission_metrics.dart';

const Key kCameraPermissionButtonKey = Key('camera_permission_button');

/// Kamerayı ancak izin varsa açar; yoksa nedenini ve çıkış yolunu gösterir.
///
/// Açılışta izni kendisi ister. Ayarlardan dönünce durumu yeniden okur:
/// okuyucu eklentisi ret sonrası kamerayı kendiliğinden başlatmıyor.
class CameraPermissionGate extends StatefulWidget {
  /// İzin varken kurulur; kamera denetleyicisi bundan önce başlamaz.
  final WidgetBuilder builder;

  const CameraPermissionGate({super.key, required this.builder});

  @override
  State<CameraPermissionGate> createState() => _CameraPermissionGateState();
}

class _CameraPermissionGateState extends State<CameraPermissionGate>
    with WidgetsBindingObserver {
  final CameraPermissionService _service = ServiceLocator()
      .get<CameraPermissionService>();

  /// `null`: henüz okunmadı ya da sistem penceresi açık.
  CameraPermission? _permission;
  bool _asked = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _check();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _check();
  }

  /// Alarm uygulamayı arka planda açmış olabilir; pencere ancak ekran
  /// öndeyken görünür, istek o ana kalır.
  bool get _isInFront {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == null || state == AppLifecycleState.resumed;
  }

  /// İzin bir kez kendiliğinden istenir. Sistem penceresi kapanınca da
  /// "öne gelindi" olayı gelir; her seferinde sorulsa pencere kapanmazdı.
  Future<void> _check() => _run(() async {
    final status = await _service.status();
    if (status == CameraPermission.granted || _asked) return status;
    if (!_isInFront) return null;
    _asked = true;
    return _service.request();
  });

  Future<void> _resolve() => _run(_service.resolve);

  Future<void> _run(Future<CameraPermission?> Function() read) async {
    if (_busy || _permission == CameraPermission.granted) return;
    _busy = true;
    try {
      final permission = await read();
      if (mounted) setState(() => _permission = permission);
    } finally {
      _busy = false;
    }
  }

  @override
  Widget build(BuildContext context) => switch (_permission) {
    CameraPermission.granted => widget.builder(context),
    null => ColoredBox(
      color: context.tokens.surface,
      child: const SizedBox.expand(),
    ),
    final permission => _denied(context, permission),
  };

  Widget _denied(BuildContext context, CameraPermission permission) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    return ColoredBox(
      color: tokens.surface,
      child: Center(
        // Dar ekranda ve büyük metinde düğme görünür alanın dışında kalmasın.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.no_photography_rounded,
                size: 48,
                color: tokens.textTertiary,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.cameraPermissionOff,
                textAlign: TextAlign.center,
                style: AppTypography.rowTitle.copyWith(
                  fontSize: kMissionLeadFontSize,
                  color: tokens.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.cameraPermissionOffHint,
                textAlign: TextAlign.center,
                style: AppTypography.rowSubtitle.copyWith(
                  fontSize: kMissionSupportFontSize,
                  color: tokens.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                key: kCameraPermissionButtonKey,
                onPressed: _resolve,
                style: ElevatedButton.styleFrom(
                  textStyle: AppTypography.rowTitle,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                ),
                child: Text(
                  permission == CameraPermission.blocked
                      ? l10n.permissionOpenSetting
                      : l10n.permissionGrant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
