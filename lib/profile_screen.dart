import 'package:flutter/material.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const SizedBox(height: 30),
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFDCEEFF),
              child: Icon(
                Icons.person,
                size: 65,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Pengguna Manage Medicine',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const Text('user@email.com'),
            const SizedBox(height: 35),
            const ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Informasi Pengguna'),
            ),
            const ListTile(
              leading: Icon(Icons.medication_outlined),
              title: Text('Tentang Aplikasi'),
              subtitle: Text('Manage Medicine Version 1.0'),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.logout),
                label: const Text('LOGOUT'),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}