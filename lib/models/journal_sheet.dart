import 'package:flutter/material.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/views/fp_chapter1_views/fp_base_view.dart';

/// Globalna funkcija koja se poziva iz bilo koje scene i prima dinamičku listu likova poglavlja
void showGameJournal({
  required BuildContext context,
  required int poi,
  required int ind,
  required int cun,
  required int sig,
  required List<FpCharacter>
  campaignCharacters, // miricV: Prihvata listu umesto pojedinačnih varijabli
  VoidCallback? onClose,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: const Color(0xFF0A0A0A),
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return JournalBottomSheetContent(
        poi: poi,
        ind: ind,
        cun: cun,
        sig: sig,
        campaignCharacters: campaignCharacters,
        onClose: onClose,
      );
    },
  );
}

class JournalBottomSheetContent extends StatelessWidget {
  final int poi;
  final int ind;
  final int cun;
  final int sig;
  final List<FpCharacter> campaignCharacters;
  final VoidCallback? onClose;

  const JournalBottomSheetContent({
    super.key,
    required this.poi,
    required this.ind,
    required this.cun,
    required this.sig,
    required this.campaignCharacters,
    this.onClose,
  });

  // Dijalog koji iskače na klik atributa ili lika
  void _showDetailsDialog(
    BuildContext context,
    String title,
    String subtitle,
    String description,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF121212),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Colors.orangeAccent, width: 1),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.orangeAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (subtitle.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.white30,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ],
        ),
        content: Text(
          description,
          style: const TextStyle(color: Colors.white70, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              AppLocalizations.of(context)!.closeButton,
              style: const TextStyle(
                color: Colors.orangeAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Padding(
      // miricV: Prilagođavanje paddinga za tastaturu i ekrane
      padding: EdgeInsets.only(
        top: 20.0,
        left: 20.0,
        right: 20.0,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20.0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // GORNJI RED: Naslov i zatvaranje
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                localizations.valeriasJournalTitle,
                style: const TextStyle(
                  color: Colors.orangeAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white54),
                onPressed: () {
                  Navigator.pop(context);
                  if (onClose != null) onClose!();
                },
              ),
            ],
          ),
          const Divider(color: Colors.white24),
          const SizedBox(height: 10),

          // SEKCIJA 1: Osnovni Atributi (Stats)
          Text(
            localizations.coreStatsTitle,
            style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatIndicator(context, 'POI', poi, Colors.blueAccent),
              _buildStatIndicator(context, 'IND', ind, Colors.purpleAccent),
              _buildStatIndicator(context, 'CUN', cun, Colors.greenAccent),
              _buildStatIndicator(context, 'SIG', sig, Colors.redAccent),
            ],
          ),
          const SizedBox(height: 25),

          // SEKCIJA 2: Odnosi na dvoru (Dinamička lista likova)
          Text(
            localizations.courtRelationshipsTitle,
            style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          // miricV: Prolazimo kroz sve prosleđene likove i generišemo njihove redove
          for (var character in campaignCharacters) ...[
            InkWell(
              onTap: () {
                // miricV: Ako lik nije otkriven, dijalog prikazuje misteriju umesto tajni
                _showDetailsDialog(
                  context,
                  character.displayName(context),
                  '',
                  character.isDiscovered
                      ? character.dynamicDesc
                      : localizations.unknownCharacterDesc,
                );
              },
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 4.0,
                ),
                child: Row(
                  children: [
                    // Dinamička ikonica lika ili znak pitanja ako je zaključan
                    Icon(
                      character.isDiscovered
                          ? character.icon
                          : Icons.help_outline,
                      color: character.isDiscovered
                          ? Colors.orangeAccent
                          : Colors.white24,
                      size: 30,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Titula lika (ili ???)
                          Text(
                            character.displayName(context),
                            style: TextStyle(
                              color: character.isDiscovered
                                  ? Colors.white
                                  : Colors.white30,
                              fontSize: 14,
                              fontWeight: character.isDiscovered
                                  ? FontWeight.normal
                                  : FontWeight.bold,
                            ),
                          ),

                          // miricV: Pravo ime (npr. Andriano) - prikazuje se samo ako je lik otkriven i ima definisano ime
                          if (character.isDiscovered &&
                              character.realName != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              character.realName!,
                              style: const TextStyle(
                                color: Colors.orangeAccent,
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],

                          const SizedBox(height: 4),
                          // Loyalty bar se iscrtava samo ako je lik otkriven na dvoru
                          // Loyalty bar se iscrtava samo ako je lik otkriven na dvoru
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: character.isDiscovered
                                  ? character.loyalty
                                  : 0.0,
                              backgroundColor: Colors.white10,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                character.isDiscovered
                                    ? Colors.orangeAccent
                                    : Colors.transparent,
                              ),
                              minHeight: 6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Procentualni prikaz lojalnosti
                    Text(
                      character.isDiscovered
                          ? '${(character.loyalty * 100).toInt()}%'
                          : '--%',
                      style: TextStyle(
                        color: character.isDiscovered
                            ? Colors.orangeAccent
                            : Colors.white24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6), // Razmak između redova likova
          ],
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Pomoćna metoda indikatora statova (ostaje ista, uz dodanu i18n podršku)
  Widget _buildStatIndicator(
    BuildContext context,
    String key,
    int value,
    Color color,
  ) {
    final localizations = AppLocalizations.of(context)!;
    String name = key;
    String desc = '';
    String subtitle = localizations.attributeSubtitle;

    if (key == 'POI') {
      name = localizations.statPoiName;
      desc = localizations.statPoiDesc;
    } else if (key == 'IND') {
      name = localizations.statIndName;
      desc = localizations.statIndDesc;
    } else if (key == 'CUN') {
      name = localizations.statCunName;
      desc = localizations.statCunDesc;
    } else if (key == 'SIG') {
      name = localizations.statSigName;
      desc = localizations.statSigDesc;
    }

    return GestureDetector(
      onTap: () => _showDetailsDialog(context, name, subtitle, desc),
      child: Column(
        children: [
          Text(
            key,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Text(
              '$value',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
