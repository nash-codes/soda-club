import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  // Mock data for placeholder UI
  static const List<Map<String, dynamic>> mockSodas = [
    {'id': 'coke', 'name': 'Coca‑Cola', 'avg': 4.6},
    {'id': 'pepsi', 'name': 'Pepsi', 'avg': 4.3},
    {'id': 'fanta', 'name': 'Fanta', 'avg': 4.0},
    {'id': 'sprite', 'name': 'Sprite', 'avg': 3.9},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Soda Club — Leaderboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: mockSodas.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final soda = mockSodas[index];
          return ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            title: Text(soda['name'] as String),
            subtitle: Text('Average rating: ${(soda['avg'] as double).toStringAsFixed(1)}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(
              context,
              '/soda',
              arguments: {'id': soda['id'], 'name': soda['name']},
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add-rating'),
        child: const Icon(Icons.add_rating_outlined),
        tooltip: 'Add a rating',
      ),
    );
  }
}