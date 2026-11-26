/* SEZIONE HOME */

import 'package:material_ui/material_ui.dart';

import '../models/filter.dart';
import '../models/parking.dart';
import '../services/location_service.dart';
import '../services/parking_utils.dart';
import '../theme/app_text_styles.dart';
import '../widgets/filter_chips.dart';
import '../widgets/nearest_card.dart';
import '../widgets/parking_card.dart';
import '../widgets/empty_state.dart';
import 'detail.dart';

class HomeScreen extends StatefulWidget {
  final List<Parcheggio> parcheggi;
  final Posizione posizione;
  final VoidCallback onVediTutti;

  const HomeScreen({
    super.key,
    required this.parcheggi,
    required this.posizione,
    required this.onVediTutti,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Filtro _filtro = Filtro.tutti;
  String _ricerca = '';

  @override
  Widget build(BuildContext context) {
    final pos = widget.posizione;

    final lista = filtraEOrdina(
      widget.parcheggi,
      filtro: _filtro,
      posizione: pos,
      ricerca: _ricerca,
    );
    final piuVicino = lista.isEmpty ? null : lista.first;
    final altri = lista.skip(1).take(3).toList();

    return Scaffold(
      body: SafeArea(
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            overscroll: false,
          ),
          child: ListView(
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              Text('Dove parcheggi oggi?', style: AppTextStyles.titleHome),
              const SizedBox(height: 4),
              Text(
                'Trova un posto libero vicino a te',
                style: AppTextStyles.bodyMuted(context),
              ),
              const SizedBox(height: 16),
          
              // Barra "Cerca un indirizzo": filtro semplice su nome e via
              TextField(
                onChanged: (testo) => setState(() => _ricerca = testo),
                decoration: const InputDecoration(
                  hintText: 'Cerca un indirizzo',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 12),
              FilterChips(
                selezionato: _filtro,
                onChanged: (f) => setState(() => _filtro = f),
              ),
              const SizedBox(height: 20),
          
              if (piuVicino == null)
                const Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: EmptyState(
                    icona: Icons.search_off, 
                    titolo: "Nessun Risultato",
                    messaggio: "Prova a cambiare filtro o a cercare un altro indirizzo."),
                )
              else ...[
                NearestCard(
                  etichetta: 'PIÙ VICINO A TE',
                  parcheggio: piuVicino,
                  distanzaMetri: distanzaMetri(pos, piuVicino),
                  onTap: () => apriDettaglio(
                    context,
                    piuVicino,
                    distanzaMetri: distanzaMetri(pos, piuVicino),
                  ),
                ),
          
                if (altri.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Text('Vicino a te', style: AppTextStyles.section),
                      const Spacer(),
                      TextButton(
                        onPressed: widget.onVediTutti,
                        child: const Text('Vedi tutti'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (final p in altri) ...[
                    ParkingCard(
                      parcheggio: p,
                      distanzaMetri: distanzaMetri(pos, p),
                      onTap: () => apriDettaglio(
                        context,
                        p,
                        distanzaMetri: distanzaMetri(pos, p),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}