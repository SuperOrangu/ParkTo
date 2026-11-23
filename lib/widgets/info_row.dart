import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

class InfoRow extends StatelessWidget {
  final String label;
  final String? valore;
  final Widget? trailing; // es. un StatusBadge, mostrato prima del valore

  const InfoRow({super.key, required this.label, this.valore, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Text(label, style: AppTextStyles.bodyMuted),
          const Spacer(),
          if (trailing != null) trailing!,
          if (trailing != null && valore != null) const SizedBox(width: 8),
          if (valore != null)
            Text(
              valore!,
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
            ),
        ],
      ),
    );
  }
}