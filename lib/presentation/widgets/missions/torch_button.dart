import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../l10n/l10n_extensions.dart';

/// QR okuyucudaki flaş düğmesi.
///
/// Karanlıkta kod okutmak flaşsız pratikte imkânsız; sabah alarmı zaten
/// karanlıkta çalıyor.
///
/// Renkleri temadan gelmez: düğme kamera görüntüsünün üstünde duruyor ve
/// arkası temadan bağımsız. Tema rengindeyken ikon, aydınlık modda karanlık
/// odada, karanlık modda da aydınlık yerde seçilmiyordu. Zemini kendisi taşır.
///
/// Flaşsız cihazda ([TorchState.unavailable]) hiç çizilmez: basılamayan bir
/// düğme göstermek, kullanıcıya olmayan bir çıkış vaat eder.
class TorchButton extends StatelessWidget {
  final TorchState state;
  final VoidCallback? onPressed;

  const TorchButton({super.key, required this.state, this.onPressed});

  static const Color _offGround = Color(0x99000000);
  static const Color _offOutline = Color(0x59FFFFFF);
  static const Color _light = Color(0xFFFFFFFF);
  static const Color _dark = Color(0xFF1A1A1A);

  bool get _isOn => state == TorchState.on;

  @override
  Widget build(BuildContext context) {
    if (state == TorchState.unavailable) return const SizedBox.shrink();
    final label = _isOn ? context.l10n.qrTorchOff : context.l10n.qrTorchOn;
    return IconButton(
      tooltip: label,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: _isOn ? _light : _offGround,
        foregroundColor: _isOn ? _dark : _light,
        side: _isOn ? null : const BorderSide(color: _offOutline),
      ),
      icon: Icon(
        _isOn ? Icons.flashlight_on_rounded : Icons.flashlight_off_rounded,
        semanticLabel: label,
      ),
    );
  }
}
