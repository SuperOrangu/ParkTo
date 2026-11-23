/* SEZIONE DEDICATA AI CHIPS DI FILTRO */

import 'package:material_ui/material_ui.dart';
import '../models/filter.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class FilterChips extends StatelessWidget {
  final Filtro selezionato;
  final ValueChanged<Filtro> onChanged;

  const FilterChips({
    super.key,
    required this.selezionato,
    required this.onChanged,
  });

  static const _etichette = {
    Filtro.tutti: 'Tutti',
    Filtro.blu: 'Blu',
    Filtro.gialli: 'Gialli',
  };

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: Filtro.values.map((f) {
        final attivo = f == selezionato;
        return ChoiceChip(
          label: Text(_etichette[f]!),
          selected: attivo,
          // Nel tema il testo è "ink"; sul chip blu selezionato serve bianco
          labelStyle: AppTextStyles.chip.copyWith(
            color: attivo ? Colors.white : AppColors.ink,
          ),
          onSelected: (_) => onChanged(f),
        );
      }).toList(),
    );
  }
}