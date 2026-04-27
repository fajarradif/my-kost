import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  color: AppTheme.black,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.home_work_rounded, color: AppTheme.white, size: 30),
              ),
              const SizedBox(height: 32),
              
              Text(
                'Selamat\nDatang.',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 12),
              const Text(
                'Masuk untuk mengakses layanan Kos Mastur dan mengelola tagihanmu.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 48),

              const TextField(
                decoration: InputDecoration(
                  hintText: 'Nama Pengguna',
                  prefixIcon: Icon(Icons.person_outline, color: Colors.black54),
                ),
              ),
              const SizedBox(height: 16),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Kata Sandi / Token',
                  prefixIcon: Icon(Icons.lock_outline, color: Colors.black54),
                ),
              ),
              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                },
                child: const Text('MASUK KE DASHBOARD'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
