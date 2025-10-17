import 'package:flutter/material.dart';

class SodaDetailScreen extends StatelessWidget {
  const SodaDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<dynamic, dynamic>?;
    final sodaId = args?['id'] as String? ?? 'unknown';
    final sodaName = args?['name'] as String? ?? 'Soda';

    // Placeholder values; replace with Firestore/Realtime DB lookups.
    final averageRating = 4.2;
    final ratingCount = 128;

    return Scaffold(
      appBar: AppBar(
        title: Text('$sodaName'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              sodaName,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber[700]),
                const SizedBox(width: 8),
                Text(
                  '$averageRating',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(width: 12),
                Text('($ratingCount ratings)'),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
                'This is a placeholder description. Replace with real soda metadata from Firestore.'),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      '/add-rating',
                      arguments: {'id': sodaId, 'name': sodaName},
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text('Add a rating'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}