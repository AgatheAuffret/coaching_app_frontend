import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/exercice.dart';

class ExerciceTileCoach extends StatefulWidget {
  const ExerciceTileCoach({
    super.key,
    required this.exercice,
    required this.onDelete,
    this.initiallyExpanded = false,
  });

  final Exercice exercice;
  final VoidCallback onDelete;
  final bool initiallyExpanded;

  @override
  State<ExerciceTileCoach> createState() => _ExerciceTileCoachState();
}

class _ExerciceTileCoachState extends State<ExerciceTileCoach> {
  late final TextEditingController _nomCtrl;
  late final TextEditingController _commentaireCtrl;
  late final TextEditingController _variationCtrl;
  late final TextEditingController _seriesCtrl;
  late final TextEditingController _repetitionsCtrl;
  late final TextEditingController _chargeCtrl;
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    final e = widget.exercice;
    _nomCtrl = TextEditingController(text: e.nom);
    _commentaireCtrl = TextEditingController(text: e.commentaire);
    _variationCtrl = TextEditingController(text: e.variation);
    _seriesCtrl = TextEditingController(text: e.series == 0 ? '' : '${e.series}');
    _repetitionsCtrl = TextEditingController(text: e.repetitions == 0 ? '' : '${e.repetitions}');
    _chargeCtrl = TextEditingController(text: e.chargeKg == 0 ? '' : '${e.chargeKg}');
    _isExpanded = widget.initiallyExpanded;
  }

  @override
  void dispose() {
    _nomCtrl.dispose();
    _commentaireCtrl.dispose();
    _variationCtrl.dispose();
    _seriesCtrl.dispose();
    _repetitionsCtrl.dispose();
    _chargeCtrl.dispose();
    super.dispose();
  }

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
          tilePadding: const EdgeInsets.only(left: 16, right: 8),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          initiallyExpanded: widget.initiallyExpanded,
          onExpansionChanged: (expanded) {
            setState(() => _isExpanded = expanded);
          },
          title: TextField(
            controller: _nomCtrl,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            decoration: _inputDecoration(hint: 'Nom de l\'exercice'),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedRotation(
                turns: _isExpanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 200),
                child: const Icon(Icons.expand_more),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                color: Colors.red.shade600,
                tooltip: 'Supprimer',
                onPressed: widget.onDelete,
              ),
            ],
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _LabeledField(
              label: 'Commentaire :',
              child: TextField(
                controller: _commentaireCtrl,
                minLines: 1,
                maxLines: 3,
                decoration: _inputDecoration(hint: 'Commentaire'),
              ),
            ),
            const SizedBox(height: 12),
            _LabeledField(
              label: 'Variation :',
              child: TextField(
                controller: _variationCtrl,
                decoration: _inputDecoration(hint: 'Variation'),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _LabeledField(
                    label: 'Séries',
                    child: TextField(
                      controller: _seriesCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: _inputDecoration(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _LabeledField(
                    label: 'Répétitions',
                    child: TextField(
                      controller: _repetitionsCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: _inputDecoration(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _LabeledField(
                    label: 'Charge (Kg)',
                    child: TextField(
                      controller: _chargeCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: _inputDecoration(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        child,
      ],
    );
  }
}
