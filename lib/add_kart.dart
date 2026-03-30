import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: const Color(0xFF1F1F1F),
      ),
      backgroundColor: const Color(0xFF1F1F1F),
      body: const Center(
        child: Text(
          'Halaman Profil',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}