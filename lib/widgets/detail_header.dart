import 'package:material_ui/material_ui.dart';

import '../models/parking.dart';
import '../services/parking_utils.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class DetailHeader extends StatelessWidget {
  final Parcheggio parcheggio;
  final double? distanzaMetri;

  const DetailHeader({super.key, required this.parcheggio, this.distanzaMetri});

  @override
  Widget build(BuildContext context) {
    final blu = parcheggio.isBlu;

    // "Via Roma 12 · 180 m da te"
    final sottotitolo = [
      parcheggio.via,
      if (distanzaMetri != null) '${formatDistanza(distanzaMetri!)} da te',
    ].join(' · ');

    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: blu ? AppColors.primary : AppColors.yellow,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            'P',
            style: AppTextStyles.titleDetail.copyWith(
              color: blu ? Colors.white : AppColors.ink, // contrasto sul giallo
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(parcheggio.nome, style: AppTextStyles.titleDetail),
              const SizedBox(height: 2),
              Text(sottotitolo, style: AppTextStyles.bodyMuted(context)),
            ],
          ),
        ),
      ],
    );
  }
}