/* BANNER "POSIZIONE NON DISPONIBILE" */

import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import '../services/location_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class LocationBanner extends StatelessWidget {
  final MotivoFallback motivo;
  final VoidCallback onConsenti; // richiede di nuovo il permesso

  const LocationBanner({
    super.key,
    required this.motivo,
    required this.onConsenti,
  });

  String get _messaggio => switch (motivo) {
        MotivoFallback.servizioDisattivato =>
          'La posizione è disattivata. Ti mostro i parcheggi vicino a Piazza Castello.',
        _ =>
          'Senza il permesso di posizione parto da Piazza Castello.',
      };

  String get _azione => switch (motivo) {
        MotivoFallback.servizioDisattivato => 'Attiva',
        MotivoFallback.permessoNegatoPerSempre => 'Impostazioni',
        _ => 'Consenti',
      };

  Future<void> _premuto() async {
    switch (motivo) {
      case MotivoFallback.servizioDisattivato:
        await Geolocator.openLocationSettings();
      case MotivoFallback.permessoNegatoPerSempre:
        await Geolocator.openAppSettings();
      default:
        onConsenti();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.warn.withValues(alpha: 0.12),
      padding: const EdgeInsets.fromLTRB(16, 6, 8, 6),
      child: Row(
        children: [
          const Icon(Icons.location_off_outlined, color: AppColors.warn),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _messaggio,
              style: AppTextStyles.body.copyWith(fontSize: 13),
            ),
          ),
          TextButton(onPressed: _premuto, child: Text(_azione)),
        ],
      ),
    );
  }
}