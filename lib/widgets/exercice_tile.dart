import 'package:flutter/material.dart';

import '../models/exercice.dart';

class ExerciceTile extends StatelessWidget {
  const ExerciceTile({super.key, required this.exercice, this.initiallyExpanded = false});

  final Exercice exercice;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey.shade300),
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          initiallyExpanded: initiallyExpanded,
          title: Text(
            exercice.nom,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Section(label: 'Commentaire :', value: exercice.commentaire),
            const SizedBox(height: 12),
            _Section(label: 'Variation :', value: exercice.variation),
            const SizedBox(height: 12),
            Row(
              children: [
                _InlineStat(label: 'Séries', value: '${exercice.series}'),
                const SizedBox(width: 16),
                _InlineStat(label: 'Répétitions', value: '${exercice.repetitions}'),
                const SizedBox(width: 16),
                _InlineStat(label: 'Charge', value: '${exercice.chargeKg} Kg'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 2),
        Text(value),
      ],
    );
  }
}

class _InlineStat extends StatelessWidget {
  const _InlineStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label : ',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}
