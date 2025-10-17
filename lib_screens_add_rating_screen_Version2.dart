import 'package:flutter/material.dart';

class AddRatingScreen extends StatefulWidget {
  const AddRatingScreen({super.key});

  @override
  State<AddRatingScreen> createState() => _AddRatingScreenState();
}

class _AddRatingScreenState extends State<AddRatingScreen> {
  double _rating = 4.0;
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    // Replace this with a call to Firestore or your backend to save the rating.
    // Example (pseudocode):
    // await FirebaseFirestore.instance.collection('ratings').add({...});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Submitted rating: ${_rating.toStringAsFixed(1)}')),
    );

    // Close screen after submit
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<dynamic, dynamic>?;
    final sodaName = args?['name'] as String? ?? 'Soda';

    return Scaffold(
      appBar: AppBar(
        title: Text('Rate $sodaName'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('How would you rate this soda?', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            Slider(
              value: _rating,
              min: 0,
              max: 5,
              divisions: 10,
              label: _rating.toStringAsFixed(1),
              onChanged: (v) => setState(() => _rating = v),
            ),
            const SizedBox(height: 8),
            Text('Rating: ${_rating.toStringAsFixed(1)}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes (optional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _submit(context),
                    child: const Text('Submit Rating'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}