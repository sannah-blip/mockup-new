/// FILE: main.dart
/// DESKRIPSI: File utama aplikasi Coffee App yang merupakan entry point
/// FUNGSI: Menginisialisasi aplikasi Flutter dan mengatur routing

import 'package:flutter/material.dart';
import 'package:mockupnew/home_page.dart';
import 'onboarding_page.dart';
import 'add_kart.dart';

/// main() - Fungsi utama aplikasi
/// Dipanggil pertama kali saat aplikasi dijalankan
/// Memanggil runApp() untuk menampilkan widget root (CoffeeApp)
void main() {
  runApp(const CoffeeApp());
}

/// CoffeeApp - Widget Stateless root aplikasi
/// Bertanggung jawab meng-configure MaterialApp dengan konfigurasi global:
/// - debugShowCheckedModeBanner: false = Menyembunyikan banner debug di corner kanan atas
/// - title: 'Coffee App' = Judul aplikasi
/// - fontFamily: 'Poppins' = Font default untuk seluruh aplikasi
/// - home: OnboardingPage() = Halaman pertama yang ditampilkan saat app launch
/// - routes: Mendefinisikan named routes untuk navigasi antar halaman
class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Menyembunyikan label debug di corner atas kanan
      debugShowCheckedModeBanner: false,
      // Judul aplikasi
      title: 'Coffee App',
      // Tema global aplikasi
      theme: ThemeData(
        // Mengatur font default ke 'Poppins'
        fontFamily: 'Poppins',
      ),
      // Halaman pertama yang ditampilkan saat app dimulai
      home: const OnboardingPage(),
      // Named routes untuk navigasi
      // Routes memungkinkan navigasi dengan nama route seperti Navigator.pushNamed(context, "/home")
      routes: {
        // Route ke HomePage - menampilkan daftar kopi
        "/home": (context) => const HomePage(),
        // Route ke ProfilePage - menampilkan profil pengguna
        "/profile": (context) => const ProfilePage()
      },
    );
  }
}

