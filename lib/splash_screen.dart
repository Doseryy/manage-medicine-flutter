import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1769AA),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipOval(
             child: Image.asset(
              'assets/OIP.webp',
                 width: 120,
                   height: 120,
                      fit: BoxFit.cover,
                        ),
                        ),
            const SizedBox(height: 25),
            const Text(
              'MANAGE MEDICINE',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Kelola Obat Jadi Lebih Mudah',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 35),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}