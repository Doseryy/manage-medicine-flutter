import 'package:flutter/material.dart';
import '../../core/theme.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..forward();
  late final Animation<double> _scale = CurvedAnimation(parent: _c, curve: Curves.elasticOut);
  late final Animation<double> _fade = CurvedAnimation(parent: _c, curve: const Interval(.3, 1, curve: Curves.easeIn));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFEAF4FD), Colors.white, Color(0xFFE8F8EF)]),
        ),
        child: SafeArea(
          child: Column(children: [
            const Spacer(flex: 3),
            ScaleTransition(
              scale: _scale,
              child: Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: mmBlue.withValues(alpha: .25), blurRadius: 30, spreadRadius: 2)],
                ),
                child: const Icon(Icons.medication_rounded, size: 72, color: mmBlue),
              ),
            ),
            const SizedBox(height: 28),
            FadeTransition(
              opacity: _fade,
              child: const Column(children: [
                Text('ManageMedicine', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF1B2A3A))),
                SizedBox(height: 4),
                Text('Kelola stok obat lebih mudah', style: TextStyle(color: Colors.black54)),
              ]),
            ),
            const Spacer(flex: 3),
            FadeTransition(
              opacity: _fade,
              child: const SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 3, color: mmGreen)),
            ),
            const SizedBox(height: 12),
            const Text('MM', style: TextStyle(color: Colors.black38, letterSpacing: 4, fontWeight: FontWeight.w600)),
            const SizedBox(height: 28),
          ]),
        ),
      ),
    );
  }
}
