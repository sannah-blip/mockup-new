/// FILE: onboarding_page.dart
/// DESKRIPSI: Halaman Onboarding / Welcome Screen
/// FUNGSI: Menampilkan halaman pembukaan aplikasi dengan informasi dan tombol untuk memulai
/// LOKASI NAVIGASI: Halaman pertama saat aplikasi pertama kali dibuka

import 'package:flutter/material.dart';

/// OnboardingPage - Widget Stateless untuk halaman onboarding
/// Menampilkan:
/// 1. Gambar welcome/banner
/// 2. Judul dan deskripsi aplikasi
/// 3. Indicator dots (menunjukkan halaman)
/// 4. Tombol "Get Started" untuk navigasi ke HomePage
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna background coklat (Color.fromRGBO(56, 36, 29, 1))
      backgroundColor: const Color.fromRGBO(56, 36, 29, 1),
      // Body berisi Column dengan layout vertikal
      body: Column(
        // MainAxisAlignment.spaceBetween = Distribusi konten dengan jarak merata
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          /// BAGIAN 1: GAMBAR WELCOME (Expanded = Mengambil ruang kosong)
          Expanded(
            child: Image.asset(
              "assets/welcome.png",
              width: double.infinity, // Lebar penuh layar
              fit: BoxFit.cover, // Gambar memenuhi container tanpa distorsi
            ),
          ),

          /// BAGIAN 2: KONTEN TEKS DENGAN PADDING
          Padding(
            // Padding horizontal 25px dari kiri dan kanan
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: const [
                // Spacing vertikal
                SizedBox(height: 15),
                // Judul utama
                Text(
                  "Time for a coffee break....",
                  textAlign: TextAlign.center, // Text rata tengah
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // Spacing vertikal
                SizedBox(height: 20),
                // Deskripsi/subtext
                Text(
                  "Your daily dose of fresh brew delivered to your doorstep. Start your coffee journey now!",
                  textAlign: TextAlign.center, // Text rata tengah
                  style: TextStyle(
                    color: Colors.white70, // Warna putih dengan opacity
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          /// BAGIAN 3: INDICATOR DOTS (Menunjukkan halaman onboarding)
          /// Tiga dots: dot pertama aktif (white), dot kedua dan ketiga tidak aktif (white38)
          Row(
            mainAxisAlignment: MainAxisAlignment.center, // Dots centered
            children: [
              dot(true), // Dot pertama aktif
              dot(false), // Dot kedua tidak aktif
              dot(false), // Dot ketiga tidak aktif
            ],
          ),
          SizedBox(height: 20),

          /// BAGIAN 4: TOMBOL "GET STARTED"
          Padding(
            padding: const EdgeInsets.only(bottom: 30, left: 25, right: 25),
            child: SizedBox(
              width: double.infinity, // Lebar penuh
              height: 55, // Tinggi tombol
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  // Warna background orange (0xFFFF9F1C)
                  backgroundColor: const Color(0xFFFF9F1C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30), // Corner radius
                  ),
                ),
                // onPressed: Ketika tombol ditekan, navigasi ke route "/home"
                onPressed: () {
                  Navigator.pushNamed(context, "/home");
                },
                child: const Text(
                  "Get Started",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// dot() - Static method untuk membuat indicator dot
  /// Parameter:
  ///   - active (bool): Menentukan apakah dot aktif (true) atau tidak (false)
  /// Return: Container dengan dot indicator
  /// Logika:
  ///   - Jika active=true: lebar 18px, warna white (aktif)
  ///   - Jika active=false: lebar 8px, warna white38 (tidak aktif)
  static Widget dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4), // Spacing antar dots
      width: active ? 18 : 8, // Lebar: 18px jika aktif, 8px jika tidak
      height: 8, // Tinggi tetap 8px
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.white38, // Warna berdasarkan status
        borderRadius: BorderRadius.circular(10), // Corner radius (oval shape)
      ),
    );
  }
}