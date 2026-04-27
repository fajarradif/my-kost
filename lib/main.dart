import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const KosMasturApp());
}

class KosMasturApp extends StatelessWidget {
  const KosMasturApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kos Mastur Mobile',
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
