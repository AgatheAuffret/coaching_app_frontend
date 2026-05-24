import 'package:flutter/material.dart';

import 'models/exercice.dart';
import 'ressources/colors.dart';
import 'widgets/exercice_tile_coach.dart';

class SeanceCoach extends StatefulWidget {
  const SeanceCoach({super.key, required this.name, required this.onBack});

  final String name;
  final VoidCallback onBack;

  @override
  State<SeanceCoach> createState() => _SeanceCoachState();
}

class _SeanceCoachState extends State<SeanceCoach> {
  final List<Exercice> _exercices = [
    const Exercice(
      nom: 'Squat',
      commentaire: 'Focus sur la profondeur du mouvement.',
      variation: 'Tempo 3-1-1',
      series: 3,
      repetitions: 8,
      chargeKg: 90,
    ),
  ];

  void _addExercice() {
    setState(() {
      _exercices.add(
        Exercice(
          nom: '',
          commentaire: '',
          variation: '',
          series: 0,
          repetitions: 0,
          chargeKg: 0,
        ),
      );
    });
  }

  void _deleteExercice(int index) {
    setState(() => _exercices.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back),
              label: const Text('Retour'),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: _addExercice,
            icon: const Icon(Icons.add),
            label: const Text('Ajouter un exercice'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(44),
            ),
          ),
        ),
        for (int i = 0; i < _exercices.length; i++)
          ExerciceTileCoach(
            key: ObjectKey(_exercices[i]),
            exercice: _exercices[i],
            initiallyExpanded: i == 0,
            onDelete: () => _deleteExercice(i),
          ),
      ],
    );
  }
}
