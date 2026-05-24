import 'package:flutter/material.dart';

import 'ressources/colors.dart';

class SeanceMenu extends StatefulWidget {
  const SeanceMenu({super.key, required this.onSeanceTap});

  final ValueChanged<String> onSeanceTap;

  @override
  State<SeanceMenu> createState() => _SeanceMenuState();
}

class _SeanceMenuState extends State<SeanceMenu> {
  final List<String> _seances = const ['Séance 1', 'Séance 2', 'Séance 3'];
  int _selectedIndex = 0;

  void _handleTap(int index) {
    setState(() => _selectedIndex = index);
    widget.onSeanceTap(_seances[index]);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: _seances.length,
      itemBuilder: (context, index) {
        final bool isSelected = index == _selectedIndex;
        return InkWell(
          onTap: () => _handleTap(index),
          child: Container(
            width: double.infinity,
            color: isSelected ? AppColors.selectedBackground : Colors.transparent,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            child: Text(
              _seances[index],
              style: TextStyle(
                fontSize: 16,
                color: isSelected ? AppColors.primary : Colors.black87,
              ),
            ),
          ),
        );
      },
    );
  }
}
