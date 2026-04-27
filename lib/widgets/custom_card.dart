import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final bool isDark;
  final EdgeInsetsGeometry padding;
  final double? width;
  final double? height;

  const CustomCard({
    super.key,
    required this.child,
    this.isDark = false,
    this.padding = const EdgeInsets.all(20),
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: isDark ? AppTheme.black : AppTheme.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isDark 
            ? [] // Jika gelap, tidak perlu shadow tegas seperti gambar referensi
            : [
                BoxShadow(
                  color: const Color(0x0A000000), // Setara dengan Colors.black.withOpacity(0.04)
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
      ),
      child: child,
    );
  }
}
