import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_card.dart';
import 'chat_screen.dart';
import 'map_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hello', 
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.normal)),
                      Text('Anak Kos', 
                        style: Theme.of(context).textTheme.headlineLarge),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: AppTheme.black,
                    child: Icon(Icons.person, color: AppTheme.white),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Informasi Kamar', style: Theme.of(context).textTheme.titleLarge),
                  const Icon(Icons.add_circle, color: AppTheme.black),
                ],
              ),
              const SizedBox(height: 16),

              // Kartu Hitam (Status Tunggakan)
              CustomCard(
                isDark: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('KOS MASTUR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text('Sisa Tunggakan', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('LUNAS', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: 2)),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                         Text('Kamar 202', style: TextStyle(color: Colors.white54, fontSize: 14)),
                         Icon(Icons.check_circle, color: Colors.white, size: 24),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Kartu Status WiFi
              Text('Status Layanan Tambahan', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              CustomCard(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(color: AppTheme.lightGrey, shape: BoxShape.circle),
                      child: const Icon(Icons.wifi, color: AppTheme.black),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Akses WiFi', style: Theme.of(context).textTheme.titleLarge),
                        Text('Aktif sampai 20 Mei', style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: AppTheme.black, borderRadius: BorderRadius.circular(12)),
                      child: const Text('Aktif', style: TextStyle(color: AppTheme.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Grid Menu Berdasarkan React
              Text('Menu Navigasi', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _buildMenuCard(context, Icons.coffee, 'Ngopi', 'Jalan-jalan', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MapScreen()))),
                  _buildMenuCard(context, Icons.message_rounded, 'Obrolan', 'PAP & Keluhan', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatScreen()))),
                  _buildMenuCard(context, Icons.receipt_long, 'Tagihan', 'Riwayat', () {}),
                  _buildMenuCard(context, Icons.people_alt, 'Penghuni', 'Daftar Warga', () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, IconData icon, String title, String subtitle, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CustomCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: AppTheme.black),
            const Spacer(),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.black)),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.accentGrey)),
          ],
        ),
      ),
    );
  }
}
