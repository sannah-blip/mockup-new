/// FILE: coffee_detail_page.dart
/// DESKRIPSI: Halaman detail produk kopi
/// FUNGSI: Menampilkan informasi detail tentang kopi yang dipilih termasuk harga, rating, deskripsi, dan ukuran
/// NAVIGASI: Dibuka dari HomePage ketika user menklik kartu kopi

import 'package:flutter/material.dart';

/// DetailPage - Widget Stateful untuk halaman detail kopi
/// Stateful karena ada perubahan state saat user memilih ukuran kopi
/// Parameter yang diterima dari HomePage:
///   - title: Nama kopi (contoh: "Cappuccino")
///   - subtitle: Deskripsi singkat (contoh: "with Chocolate")
///   - price: Harga kopi (contoh: "4.53")
///   - image: Path gambar aset (contoh: "assets/kopi.png")
///   - rating: Rating kopi (contoh: "4.8")
class DetailPage extends StatefulWidget {
  final String title; // Nama kopi
  final String subtitle; // Deskripsi singkat
  final String price; // Harga kopi
  final String image; // Path ke gambar kopi
  final String rating; // Rating bintang kopi

  const DetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.image,
    required this.rating,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

/// _DetailPageState - State untuk DetailPage
/// Mengelola state untuk:
///   - selectedSize: Ukuran yang dipilih pengguna (S, M, atau L)
class _DetailPageState extends State<DetailPage> {
  /// selectedSize - Variabel untuk menyimpan ukuran kopi yang dipilih
  /// Default value: "M" (Medium)
  /// Bisa diubah menjadi "S" (Small) atau "L" (Large)
  String selectedSize = "M";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Background color abu-abu muda

      body: SafeArea(
        // SafeArea memastikan konten tidak tertutup status bar atau notch
        child: Column(
          children: [
            /// ===== BAGIAN 1: GAMBAR KOPI DI ATAS =====
            /// Stack digunakan untuk overlaying tombol back dan favorite di atas gambar
            Stack(
              children: [
                /// Container dengan gambar kopi
                Container(
                  margin: const EdgeInsets.all(20), // Margin dari tepi
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20), // Corner radius
                    color: Colors.white,
                  ),
                  child: Center(
                    // Menampilkan gambar kopi dari widget parameter
                    child: Image.asset(
                      widget.image,
                      height: 200,
                    ),
                  ),
                ),

                /// TOMBOL BACK (Panah Kembali)
                /// Positioned: Menempatkan di top-left
                Positioned(
                  top: 10,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    // onPressed: Ketika ditekan, pop halaman (kembali ke HomePage)
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                /// TOMBOL FAVORITE (Hati)
                /// Positioned: Menempatkan di top-right
                Positioned(
                  top: 10,
                  right: 10,
                  child: Icon(Icons.favorite_border), // Hati kosong (belum di-like)
                ),
              ],
            ),

            /// ===== BAGIAN 2: KONTEN DETAIL (BERWARNA PUTIH) =====
            /// Expanded mengambil ruang kosong yang tersisa
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20), // Padding internal
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(25), // Top corner radius (container melengkung di atas)
                  ),
                ),

                child: Column(
                  // CrossAxisAlignment.start = Konten rata kiri
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// SUB-BAGIAN A: JUDUL DAN SUBTITLE
                    Text(
                      // Menampilkan nama kopi dari parameter
                      widget.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5), // Jarak vertikal

                    // Menampilkan deskripsi singkat (contoh: "with Chocolate")
                    Text(
                      widget.subtitle,
                      style: const TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 10),

                    /// SUB-BAGIAN B: RATING DAN JUMLAH REVIEW
                    Row(
                      children: [
                        // Ikon bintang
                        const Icon(Icons.star, color: Colors.orange, size: 18),
                        const SizedBox(width: 5),
                        // Rating value (contoh: "4.8")
                        Text(
                          widget.rating,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 5),
                        // Jumlah review
                        const Text(
                          "(2,330)", // 2,330 reviews
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),

                    /// Garis pembatas (Divider)
                    const Divider(height: 30),

                    /// SUB-BAGIAN C: DESKRIPSI PRODUK
                    const Text(
                      "Description", // Label "Description"
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // Deskripsi detail tentang cappuccino
                    const Text(
                      "A cappuccino is an approximately 150 ml beverage, "
                          "with 25 ml of espresso coffee and 85 ml of fresh milk.",
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 20),

                    /// SUB-BAGIAN D: PEMILIHAN UKURAN
                    const Text(
                      "Size", // Label "Size"
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 10),

                    /// ROW DENGAN 3 TOMBOL UKURAN (S, M, L)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      // Membuat 3 tombol untuk S, M, L
                      children: ["S", "M", "L"].map((size) {
                        // Cek apakah ukuran ini yang sedang dipilih
                        bool isSelected = selectedSize == size;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedSize = size;
                            });
                          },
                          child: Container(
                            width: 80,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFC67C4E)
                                    : Colors.grey.shade300,
                              ),
                              color: isSelected
                                  ? const Color(0xFFFFF3EC)
                                  : Colors.transparent,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              size,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? const Color(0xFFC67C4E)
                                    : Colors.black,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const Spacer(),

                    /// PRICE + BUTTON
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Price",
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              "\$${widget.price}",
                              style: const TextStyle(
                                fontSize: 20,
                                color: Color(0xFFC67C4E),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 20),

                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFC67C4E),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {},
                            child: const Text(
                              "Buy Now",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}