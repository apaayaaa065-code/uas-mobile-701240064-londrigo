
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const LondrigoApp());
}

class LondrigoApp extends StatelessWidget {
  const LondrigoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Londrigo',
      theme: ThemeData(
        primaryColor: const Color(0xFF1677D2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1677D2),
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
