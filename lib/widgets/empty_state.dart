/* SEZIONE DEDICATA ALLO STATO "NESSUN RISULTATO" */

import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

class EmptyState extends StatelessWidget {
  final IconData icona;
  final String titolo;
  final String? messaggio;

  const EmptyState({
    super.key,
    required this.icona,
    required this.titolo,
    this.messaggio,
  });

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icona, size: 48, color: muted),
            const SizedBox(height: 12),
            Text(
              titolo,
              style: AppTextStyles.section,
              textAlign: TextAlign.center,
            ),
            if (messaggio != null) ...[
              const SizedBox(height: 6),
              Text(
                messaggio!,
                style: AppTextStyles.body.copyWith(color: muted),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}