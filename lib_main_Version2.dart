import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// If you use flutterfire CLI, you'll generate firebase_options.dart.
// import 'firebase_options.dart';

import 'screens/leaderboard_screen.dart';
import 'screens/soda_detail_screen.dart';
import 'screens/add_rating_screen.dart';
import 'screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Basic initialize. If you use generated options, pass them:
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Firebase.initializeApp();
  runApp(const SodaClubApp());
}

class SodaClubApp extends StatelessWidget {
  const SodaClubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Soda Club',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LeaderboardScreen(),
        '/soda': (context) => const SodaDetailScreen(),
        '/add-rating': (context) => const AddRatingScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}