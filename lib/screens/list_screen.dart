/* SEZIONE DEDICATA ALLA LISTA */

import 'package:material_ui/material_ui.dart';

import '../models/filter.dart';
import '../models/parking.dart';
import '../services/location_service.dart';
import '../services/parking_utils.dart';
import '../theme/app_text_styles.dart';
import '../widgets/filter_chips.dart';
import '../widgets/parking_card.dart';
import '../widgets/empty_state.dart';
import 'detail.dart';

class ListScreen extends StatefulWidget {
  final List<Parcheggio> parcheggi;
  final Posizione posizione;

  const ListScreen({
    super.key,
    required this.parcheggi,
    required this.posizione,
  });

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  Filtro _filtro = Filtro.tutti;

  @override
  Widget build(BuildContext context) {
    final lista = filtraEOrdina(
      widget.parcheggi,
      filtro: _filtro,
      posizione: widget.posizione,
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Parcheggi vicini', style: AppTextStyles.titleScreen),
                  const SizedBox(height: 4),
                  Text('Ordinati per distanza', style: AppTextStyles.bodyMuted(context)),
                  const SizedBox(height: 16),
                  FilterChips(
                    selezionato: _filtro,
                    onChanged: (f) => setState(() => _filtro = f),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: lista.isEmpty
                  ? const EmptyState(
                    icona: Icons.search_off, 
                    titolo: "Nessun risultato",
                    messaggio: "Nessun parcheggio per questo filtro.",)
                  : ListView.separated(
                      physics: const ClampingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      itemCount: lista.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        final p = lista[i];
                        return ParkingCard(
                          parcheggio: p,
                          distanzaMetri: distanzaMetri(widget.posizione, p),
                          onTap: () => apriDettaglio(context, p, distanzaMetri: distanzaMetri(widget.posizione, p)),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}