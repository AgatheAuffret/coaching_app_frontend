import 'package:flutter/material.dart';

import 'models/exercice.dart';
import 'widgets/exercice_tile.dart';

class SeanceAthlete extends StatelessWidget {
  const SeanceAthlete({super.key, required this.name, required this.onBack});

  final String name;
  final VoidCallback onBack;

  static const List<Exercice> _exercices = [
    Exercice(
      nom: 'Squat',
      commentaire: 'Focus sur la profondeur du mouvement.',
      variation: 'Tempo 3-1-1',
      series: 3,
      repetitions: 8,
      chargeKg: 90,
    ),
    Exercice(
      nom: 'Item',
      commentaire: '',
      variation: '',
      series: 0,
      repetitions: 0,
      chargeKg: 0,
    ),
    Exercice(
      nom: 'Item',
      commentaire: '',
      variation: '',
      series: 0,
      repetitions: 0,
      chargeKg: 0,
    ),
    Exercice(
      nom: 'Item',
      commentaire: '',
      variation: '',
      series: 0,
      repetitions: 0,
      chargeKg: 0,
    ),
    Exercice(
      nom: 'Item',
      commentaire: '',
      variation: '',
      series: 0,
      repetitions: 0,
      chargeKg: 0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: _exercices.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back),
                label: const Text('Retour'),
              ),
            ),
          );
        }
        final exerciceIndex = index - 1;
        return ExerciceTile(
          exercice: _exercices[exerciceIndex],
          initiallyExpanded: exerciceIndex == 0,
        );
      },
    );
  }
}
