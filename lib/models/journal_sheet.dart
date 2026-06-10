import 'package:flutter/material.dart';

// Podaci za atribute spremni za prevod (i18n)
const Map<String, Map<String, String>> statLore = {
  'POI': {
    'fullName': 'Poise',
    'description': 'Your public mask and courtly composure.',
  },
  'IND': {
    'fullName': 'Individuality',
    'description': 'The measure of your free will and personal identity.',
  },
  'CUN': {
    'fullName': 'Cunning',
    'description':
        'Your sharpest weapon for strategic deceit. Essential for manipulation.',
  },
  'SIG': {
    'fullName': 'Suspicion',
    'description': 'The court\'s metric of distrust.',
  },
};

/// Globalna funkcija koja se poziva iz bilo koje scene
void showGameJournal({
  required BuildContext context,
  required int poi,
  required int ind,
  required int cun,
  required int sig,
  required double captainLoyalty,
  required String captainDescription, // Dinamički opis koji Valerija menja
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
        captainLoyalty: captainLoyalty,
        captainDescription: captainDescription,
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
  final double captainLoyalty;
  final String captainDescription;
  final VoidCallback? onClose;

  const JournalBottomSheetContent({
    super.key,
    required this.poi,
    required this.ind,
    required this.cun,
    required this.sig,
    required this.captainLoyalty,
    required this.captainDescription,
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
            child: const Text(
              'CLOSE',
              style: TextStyle(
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
    return Padding(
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Valeria\'s Journal',
                style: TextStyle(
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
          const Text(
            'Core Stats (Tap to inspect)',
            style: TextStyle(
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
          const Text(
            'Court Relationships & Shadows',
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          // Klikabilni red za Kapetana Garde
          InkWell(
            onTap: () => _showDetailsDialog(
              context,
              'Captain of the Guard',
              'Faction: Royalists (Doubtful)',
              captainDescription,
            ),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 4.0,
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.shield,
                    color: Colors.orangeAccent,
                    size: 30,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Captain of the Guard (Loyalty)',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: captainLoyalty,
                            backgroundColor: Colors.white10,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.orangeAccent,
                            ),
                            minHeight: 6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${(captainLoyalty * 100).toInt()}%',
                    style: const TextStyle(
                      color: Colors.orangeAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStatIndicator(
    BuildContext context,
    String key,
    int value,
    Color color,
  ) {
    final name = statLore[key]?['fullName'] ?? key;
    final desc = statLore[key]?['description'] ?? '';

    return GestureDetector(
      onTap: () => _showDetailsDialog(context, name, 'Attribute', desc),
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
