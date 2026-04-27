import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 32.0, 
              // Tambahkan jarak bawah mengikuti tinggi keyboard agar tidak tertutup
              vertical: MediaQuery.of(context).size.height * 0.1, 
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Header Logo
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
                
                // Teks Salam
                Text(
                  'Selamat\nDatang.',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(height: 1.1),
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

                // Area Form Input
                const TextField(
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'Nama Pengguna',
                    prefixIcon: Icon(Icons.person_outline, color: Colors.black54),
                  ),
                ),
                const SizedBox(height: 16),
                const TextField(
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    hintText: 'Kata Sandi / Token',
                    prefixIcon: Icon(Icons.lock_outline, color: Colors.black54),
                  ),
                ),
                const SizedBox(height: 48),

                // Tombol Masuk Layar Penuh (Mobile Style)
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: const Text('MASUK KE KOS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
