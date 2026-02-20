import 'package:flutter/material.dart';

/// Placeholder dashboard page – will be fully implemented in Phase 2.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BlueTide Dashboard')),
      body: const Center(
        child: Text('Dashboard — Phase 2'),
      ),
    );
  }
}
