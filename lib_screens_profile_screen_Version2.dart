import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Replace with real user info when connecting Auth.
    final String userName = 'Guest User';
    final String email = 'guest@example.com';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(radius: 36, child: Text(userName[0])),
            const SizedBox(height: 12),
            Text(userName, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(email, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Hook up sign out via FirebaseAuth when ready.
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sign out not implemented in this placeholder.')),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Sign out'),
            ),
          ],
        ),
      ),
    );
  }
}