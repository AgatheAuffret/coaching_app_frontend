import 'package:coaching_app/seance_coach.dart';
import 'package:flutter/material.dart';

import 'seance_athlete.dart';
import 'seance_menu.dart';
import 'widgets/app_header.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  String? _openedSeance;

  void _openSeance(String name) {
    setState(() => _openedSeance = name);
  }

  void _closeSeance() {
    setState(() => _openedSeance = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(),
      appBar: const AppHeader(),
      backgroundColor: Colors.white,
      body: IndexedStack(
        index: _openedSeance == null ? 0 : 1,
        children: [
          SeanceMenu(onSeanceTap: _openSeance),
          SeanceCoach(name: _openedSeance ?? '', onBack: _closeSeance),
        ],
      ),
    );
  }
}
