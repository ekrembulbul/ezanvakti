import 'package:flutter/material.dart';

import '../../core/theme/app_typography.dart';
import '../../core/theme/tokens_context.dart';
import '../../core/utils/app_logger.dart';
import '../../features/permissions/domain/permission_setup.dart';
import '../../l10n/l10n_extensions.dart';
import '../widgets/common/app_surface.dart';
import '../widgets/common/grouped_list.dart';

/// Konum seçildikten sonra bir kez açılan izin ekranı. Satırlar izin
/// verilmeden de geçilebilir; uyarılar Hatırlatıcılar ekranında sürer.
class PermissionSetupScreen extends StatefulWidget {
  final PermissionSetup setup;
  final List<PermissionStep> steps;
  final VoidCallback onFinished;

  const PermissionSetupScreen({
    super.key,
    required this.setup,
    required this.steps,
    required this.onFinished,
  });

  @override
  State<PermissionSetupScreen> createState() => _PermissionSetupScreenState();
}

class _PermissionSetupScreenState extends State<PermissionSetupScreen>
    with WidgetsBindingObserver {
  /// Bu ölçekten büyük metinde düğme satırın altına iner; yanda kalırsa
  /// dar ekranda metne yer kalmıyor.
  static const double _stackedTextScale = 1.3;

  Set<PermissionStep> _granted = {};
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Ayar ekranından dönüldü: değişiklik burada görünür.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final granted = <PermissionStep>{};
    for (final step in widget.steps) {
      try {
        if (await widget.setup.isGranted(step)) granted.add(step);
      } catch (e, s) {
        AppLogger().warning(
          'Permission state unavailable (${step.name})',
          e,
          s,
        );
      }
    }
    if (mounted) setState(() => _granted = granted);
  }

  Future<void> _request(PermissionStep step) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await widget.setup.request(step);
    } catch (e, s) {
      AppLogger().warning('Permission request failed (${step.name})', e, s);
    }
    await _refresh();
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _finish() async {
    try {
      await widget.setup.markDone();
    } catch (e, s) {
      // Kayıt yazılamadıysa ekran sonraki açılışta yeniden gelir.
      AppLogger().warning('Permission setup flag not saved', e, s);
    }
    if (mounted) widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    return Scaffold(
      body: AppSurface(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ListView(
                  children: [
                    const SizedBox(height: 32),
                    Text(
                      l10n.permissionSetupTitle,
                      textAlign: TextAlign.center,
                      style: AppTypography.setupTitle.copyWith(
                        color: tokens.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.permissionSetupBody,
                      textAlign: TextAlign.center,
                      style: AppTypography.rowSubtitle.copyWith(
                        color: tokens.textSecondary,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 28),
                    GroupedList(
                      children: [
                        for (final step in widget.steps) _buildRow(step),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _finish,
                style: ElevatedButton.styleFrom(
                  backgroundColor: tokens.accent,
                  foregroundColor: tokens.backgroundStops.last,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  textStyle: AppTypography.rowTitle,
                ),
                child: Text(l10n.actionContinue),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(PermissionStep step) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    final (icon, title, hint) = switch (step) {
      PermissionStep.notifications => (
        Icons.notifications_rounded,
        l10n.remindersNotifications,
        l10n.permissionNotificationsHint,
      ),
      PermissionStep.alarms => (
        Icons.alarm_rounded,
        l10n.remindersAlarms,
        l10n.permissionAlarmsHint,
      ),
      PermissionStep.autostart => (
        Icons.restart_alt_rounded,
        l10n.permissionAutostart,
        l10n.permissionAutostartHint,
      ),
      PermissionStep.battery => (
        Icons.battery_alert_rounded,
        l10n.permissionBattery,
        l10n.permissionBatteryHint,
      ),
    };

    final action = _granted.contains(step)
        ? Icon(
            Icons.check_circle_rounded,
            color: tokens.success,
            size: 26,
            semanticLabel: l10n.permissionDone,
          )
        : OutlinedButton(
            onPressed: _busy ? null : () => _request(step),
            style: OutlinedButton.styleFrom(
              foregroundColor: tokens.accent,
              side: BorderSide(color: tokens.accent),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: AppTypography.upcomingRemaining,
            ),
            child: Text(
              widget.setup.opensSettings(step)
                  ? l10n.permissionOpenSetting
                  : l10n.permissionGrant,
            ),
          );
    final stacked =
        MediaQuery.textScalerOf(context).scale(1) > _stackedTextScale;

    return GroupedRow(
      icon: icon,
      iconColor: tokens.accent,
      growWithContent: true,
      title: Text(title, maxLines: 2),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(hint, maxLines: 20),
          if (stacked) ...[const SizedBox(height: 8), action],
        ],
      ),
      trailing: stacked ? null : action,
    );
  }
}
