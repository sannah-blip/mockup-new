# 📱 DOKUMENTASI APLIKASI COFFEE APP

## 📋 Daftar Isi
1. [Struktur Proyek](#struktur-proyek)
2. [Penjelasan File-File](#penjelasan-file-file)
3. [Alur Navigasi](#alur-navigasi)
4. [Penjelasan Komponen](#penjelasan-komponen)

---

## 📁 Struktur Proyek

```
lib/
├── main.dart                    # File utama entry point aplikasi
├── onboarding_page.dart         # Halaman onboarding/welcome
├── home_page.dart               # Halaman utama daftar kopi
├── coffee_detail_page.dart      # Halaman detail produk kopi
└── add_kart.dart                # Halaman profil pengguna
```

---

## 📄 Penjelasan File-File

### 1. **main.dart** - File Utama Aplikasi

#### Fungsi Utama:
- **Entry Point**: File yang pertama kali dijalankan saat aplikasi dimulai
- **Konfigurasi Global**: Mengatur tema, routing, dan widget root

#### Kode Penting:

```dart
void main() {
  runApp(const CoffeeApp());
}
```
- `main()` adalah fungsi pertama yang dipanggil oleh Flutter
- `runApp()` menampilkan widget root aplikasi (CoffeeApp)

#### Kelas CoffeeApp (Stateless Widget):

```dart
class CoffeeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  // Menyembunyikan label debug
      title: 'Coffee App',                 // Judul aplikasi
      theme: ThemeData(
        fontFamily: 'Poppins',              // Font default: Poppins
      ),
      home: const OnboardingPage(),         // Halaman pertama saat launch
      routes: {
        "/home": (context) => const HomePage(),      // Route ke HomePage
        "/profile": (context) => const ProfilePage() // Route ke ProfilePage
      },
    );
  }
}
```

**Penjelasan Routes:**
- `debugShowCheckedModeBanner: false` = Menghilangkan banner "DEBUG" di corner kanan
- `fontFamily: 'Poppins'` = Seluruh teks menggunakan font Poppins
- `home: OnboardingPage()` = Halaman pertama yang muncul saat app dibuka
- `routes` = Dictionary untuk navigasi antar halaman dengan nama

---

### 2. **onboarding_page.dart** - Halaman Sambutan

#### Fungsi:
- Menampilkan halaman pembukaan aplikasi
- Memberikan informasi singkat tentang aplikasi
- Tombol untuk memulai aplikasi

#### Struktur Halaman:

```
┌─────────────────────────────────┐
│  Gambar Welcome (Full Screen)   │
├─────────────────────────────────┤
│  "Time for a coffee break...."  │  ← Judul
│  (Deskripsi singkat aplikasi)   │  ← Subtitle
├─────────────────────────────────┤
│          ⚪ ⚪ ⚪               │  ← Indicator dots (halaman 1/3)
├─────────────────────────────────┤
│     [ Get Started Button ]       │  ← Tombol untuk lanjut
└─────────────────────────────────┘
```

#### Komponen Utama:

**a) Gambar Welcome**
```dart
Expanded(
  child: Image.asset(
    "assets/welcome.png",
    width: double.infinity,    // Lebar penuh layar
    fit: BoxFit.cover,        // Gambar memenuhi tanpa distorsi
  ),
)
```

**b) Teks Deskripsi**
```dart
Text(
  "Time for a coffee break....",
  textAlign: TextAlign.center,
  style: TextStyle(
    color: Colors.white,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
)
```

**c) Indicator Dots** (fungsi statis `dot()`)
```dart
static Widget dot(bool active) {
  return Container(
    width: active ? 18 : 8,        // Lebar berubah: 18px (aktif), 8px (tidak aktif)
    height: 8,
    color: active ? Colors.white : Colors.white38,
    borderRadius: BorderRadius.circular(10),
  );
}
```
- Ketika `active=true`: Dot lebih lebar (18px), warna putih
- Ketika `active=false`: Dot lebih kecil (8px), warna putih tembus

**d) Tombol Get Started**
```dart
ElevatedButton(
  onPressed: () {
    Navigator.pushNamed(context, "/home");  // Navigasi ke HomePage
  },
  child: const Text("Get Started"),
)
```

---

### 3. **home_page.dart** - Halaman Utama Daftar Kopi

#### Fungsi:
- Menampilkan daftar produk kopi dalam bentuk grid
- Kategori filter (Cappuccino, Machiato, Latte)
- Search bar untuk mencari kopi
- Bottom navigation bar
- Ketika produk diklik → buka halaman detail

#### Struktur Halaman:

```
┌─────────────────────────────────────┐
│  Location: West, Balurghat  [👤]   │  ← Header dengan profil
├─────────────────────────────────────┤
│  [🔍 Search coffee      🎛️]        │  ← Search bar floating
├─────────────────────────────────────┤
│  [Cappuccino] [Machiato] [Latte]   │  ← Kategori (tab filter)
├─────────────────────────────────────┤
│  ┌──────────────┐  ┌──────────────┐│  ← Grid 2 kolom dengan kartu kopi
│  │    Kopi 1    │  │    Kopi 2    ││
│  └──────────────┘  └──────────────┘│
│  ┌──────────────┐  ┌──────────────┐│
│  │    Kopi 3    │  │    Kopi 4    ││
│  └──────────────┘  └──────────────┘│
├─────────────────────────────────────┤
│ [🏠] [❤️] [🛍️] [🔔]              │  ← Bottom navigation bar
└─────────────────────────────────────┘
```

#### Komponen Utama:

**a) Header dengan Lokasi dan Profil**
```dart
Container(
  height: 180,
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color.fromRGBO(49, 49, 49, 88),      // Abu-abu gelap
        Color.fromRGBO(19, 19, 19, 100)      // Hitam
      ],
    ),
  ),
  child: Row(
    children: [
      Column(
        children: [
          Text("Location"),                 // Label
          Text("West, Balurghat"),          // Lokasi
        ],
      ),
      GestureDetector(
        onTap: () => Navigator.pushNamed(context, "/profile"),
        child: Image.asset("assets/aww.png", width: 40, height: 40),
      ),
    ],
  ),
)
```
- Gradient background dari abu-abu ke hitam
- Teks lokasi di kiri
- Foto profil di kanan (clickable → buka ProfilePage)

**b) Search Bar Floating** (menggunakan `Positioned` di dalam Stack)
```dart
Positioned(
  top: 150,
  left: 20,
  right: 20,
  child: Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(...)],  // Shadow
    ),
    child: Row(
      children: [
        Icon(Icons.search),                    // Ikon search
        Expanded(child: Text("Search coffee")),
        Container(
          color: Color(0xFFC67C4E),            // Orange
          child: Icon(Icons.tune),             // Filter icon
        ),
      ],
    ),
  ),
)
```

**c) Kategori Kopi** (fungsi statis `category()`)
```dart
static Widget category(String text, bool active) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
    decoration: BoxDecoration(
      color: active ? Color(0xFFC67C4E) : Colors.transparent,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: active ? Colors.white : Colors.black54,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
```
- Jika `active=true`: Background orange, teks putih (tab aktif)
- Jika `active=false`: Background transparan, teks abu-abu

**d) Grid Kopi** (menggunakan `GridView.count`)
```dart
GridView.count(
  crossAxisCount: 2,           // 2 kolom
  crossAxisSpacing: 15,        // Jarak antar kolom
  mainAxisSpacing: 15,         // Jarak antar baris
  childAspectRatio: 0.75,      // Rasio width:height
  children: [
    CoffeeCard(...),           // Kartu kopi (widget custom)
    CoffeeCard(...),
    // ...
  ],
)
```

**e) Bottom Navigation Bar**
```dart
Container(
  height: 60,
  color: Colors.white,
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      Icon(Icons.home, color: Colors.orange),       // Home (aktif)
      Icon(Icons.favorite_border),                  // Favorites
      Icon(Icons.shopping_bag_outlined),            // Cart/Bag
      Icon(Icons.notifications_none),               // Notifications
    ],
  ),
)
```

#### Widget CoffeeCard (Custom Widget)

**Fungsi:** Menampilkan kartu produk kopi dalam grid

**Struktur:**
```
┌──────────────┐
│  [Gambar]    │  ← GestureDetector (clickable)
├──────────────┤
│ Cappuccino   │  ← Title
│ with Oat Milk│  ← Subtitle
│ $3.90  [➕]  │  ← Price dan tombol add
└──────────────┘
```

**Kode:**
```dart
class CoffeeCard extends StatelessWidget {
  final String title, subtitle, price, image, rating;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          // IMAGE - Clickable untuk buka detail
          Expanded(
            child: GestureDetector(
              onTap: onTap,  // Navigasi ke DetailPage
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          // CONTENT
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Text(title),              // Nama kopi
                Text(subtitle),           // Deskripsi
                Row(
                  children: [
                    Text("\$$price"),     // Harga
                    Container(
                      color: Color(0xFFC67C4E),
                      child: Icon(Icons.add),  // Tombol tambah
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

---

### 4. **coffee_detail_page.dart** - Halaman Detail Kopi

#### Fungsi:
- Menampilkan detail lengkap produk kopi
- Rating dan jumlah review
- Deskripsi produk
- Pilihan ukuran (S, M, L)
- Harga dan tombol "Buy Now"

#### Struktur Halaman:

```
┌─────────────────────────────┐
│ [←] [Gambar Kopi]   [❤️]   │  ← Tombol back, gambar, tombol favorite
├─────────────────────────────┤
│ Cappuccino                  │  ← Title
│ with Chocolate              │  ← Subtitle
│ ⭐ 4.8 (2,330)             │  ← Rating
├─────────────────────────────┤
│ Description                 │
│ Deskripsi detail produk...  │
├─────────────────────────────┤
│ Size                        │
│ [S]    [M]    [L]          │  ← Pilihan ukuran (M dipilih)
├─────────────────────────────┤
│ Price: $4.53  [Buy Now]     │  ← Harga dan tombol beli
└─────────────────────────────┘
```

#### Kelas DetailPage (Stateful Widget)

```dart
class DetailPage extends StatefulWidget {
  final String title, subtitle, price, image, rating;  // Parameter input
  
  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  String selectedSize = "M";  // State: ukuran yang dipilih
  
  @override
  Widget build(BuildContext context) {
    // ... UI building code ...
  }
}
```

**Mengapa StatefulWidget?**
- Perlu menyimpan state `selectedSize` yang dapat berubah saat user klik
- Ketika ukuran berubah → `setState()` untuk rebuild widget

#### Komponen Utama:

**a) Header dengan Gambar**
```dart
Stack(
  children: [
    // Gambar
    Container(
      child: Image.asset(widget.image, height: 200),
    ),
    // Tombol back (top-left)
    Positioned(
      top: 10,
      left: 10,
      child: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),  // Kembali ke halaman sebelumnya
      ),
    ),
    // Tombol favorite (top-right)
    Positioned(
      top: 10,
      right: 10,
      child: Icon(Icons.favorite_border),
    ),
  ],
)
```

**b) Rating**
```dart
Row(
  children: [
    Icon(Icons.star, color: Colors.orange),
    Text(widget.rating),           // Contoh: "4.8"
    Text("(2,330)"),               // Jumlah review
  ],
)
```

**c) Deskripsi**
```dart
Text("Description"),
Text("A cappuccino is an approximately 150 ml beverage..."),
```

**d) Pilihan Ukuran** (interaktif)
```dart
Row(
  children: ["S", "M", "L"].map((size) {
    bool isSelected = selectedSize == size;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedSize = size;  // Update state
        });
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Color(0xFFC67C4E) : Colors.grey,
          ),
          color: isSelected ? Color(0xFFFFF3EC) : Colors.transparent,
        ),
        child: Text(
          size,
          style: TextStyle(
            color: isSelected ? Color(0xFFC67C4E) : Colors.black,
          ),
        ),
      ),
    );
  }).toList(),
)
```

**Logika:**
- Jika ukuran dipilih: border orange, background orange muda
- Jika tidak dipilih: border abu-abu, background transparan

**e) Harga dan Tombol Beli**
```dart
Row(
  children: [
    Column(
      children: [
        Text("Price"),
        Text("\$${widget.price}", style: TextStyle(fontSize: 20, color: Color(0xFFC67C4E))),
      ],
    ),
    ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFC67C4E)),
      onPressed: () {},  // Action untuk beli
      child: Text("Buy Now"),
    ),
  ],
)
```

---

### 5. **add_kart.dart** - Halaman Profil

#### Fungsi:
- Menampilkan halaman profil pengguna (atau cart/keranjang)

#### Kode:
```dart
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: Color(0xFF1F1F1F),  // Background gelap
      ),
      backgroundColor: Color(0xFF1F1F1F),
      body: Center(
        child: Text(
          'Halaman Profil',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
```

**AppBar:**
- Judul: "Profile"
- Background: Warna coklat gelap (0xFF1F1F1F)
- Tombol back otomatis ada (default dari AppBar)

---

## 🔄 Alur Navigasi

```
┌──────────────┐
│ OnboardingPage
│ (Halaman 1)  
└────────┬─────┘
         │ (Tombol "Get Started")
         ↓
     ┌────────────┐
     │ HomePage   │
     │ (Halaman 2)│
     └───┬────┬──┐
         │    │  │
    Klik │    │  └─→ [👤] = Ke ProfilePage
    Kartu│    │
         │    └─→ [🏠] = Stay di HomePage
         ↓
    ┌──────────────┐
    │ DetailPage   │
    │ (Halaman 3)  │
    └──────┬───────┘
           │ (Tombol Back atau Navigasi)
           ↓
       HomePage
```

**Cara Navigasi:**

1. **Push**: Menambah halaman ke stack (halaman sebelumnya masih ada di belakang)
   ```dart
   Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(...)));
   ```

2. **Push Named**: Menggunakan named route yang sudah didefinisikan di main.dart
   ```dart
   Navigator.pushNamed(context, "/home");
   ```

3. **Pop**: Kembali ke halaman sebelumnya
   ```dart
   Navigator.pop(context);
   ```

---

## 🎨 Penjelasan Komponen

### Warna-Warna Utama

| Warna | Hex Code | Penggunaan |
|-------|----------|-----------|
| Orange | 0xFFC67C4E | Primary color (tombol, highlight) |
| Coklat Gelap | 0xFF1F1F1F | Background utama, header |
| Putih | 0xFFFFFFFF | Konten, text |
| Abu-abu | 0xFF808080 | Secondary text, border |
| Orange Muda | 0xFFFFF3EC | Background highlight |

### StatelessWidget vs StatefulWidget

| Jenis | Kapan Digunakan | Contoh |
|-------|-----------------|--------|
| **StatelessWidget** | Widget yang tidak berubah | OnboardingPage, Button |
| **StatefulWidget** | Widget dengan state yang berubah | DetailPage (ukuran berubah) |

**Perbedaan:**
```dart
// StatelessWidget - Tidak punya state
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) { ... }
}

// StatefulWidget - Punya state yang dapat berubah
class MyWidget extends StatefulWidget {
  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  // Di sini bisa define variabel state
  @override
  Widget build(BuildContext context) { ... }
}
```

### Layout Widgets

| Widget | Fungsi |
|--------|--------|
| **Column** | Menyusun widget secara vertikal (dari atas ke bawah) |
| **Row** | Menyusun widget secara horizontal (dari kiri ke kanan) |
| **Stack** | Overlay widget satu sama lain (seperti layers) |
| **Expanded** | Membuat widget mengisi sisa ruang |
| **Positioned** | Menentukan posisi absolut di dalam Stack |
| **GridView** | Menyusun widget dalam bentuk grid (baris × kolom) |

### Gesture dan Event

| Gesture | Fungsi |
|---------|--------|
| **GestureDetector** | Mendeteksi gesture (tap, swipe, dll) |
| **onTap** | Dipicu saat user tap/klik |
| **onPressed** | Dipicu saat button ditekan |

---

## 📊 Ringkasan

| File | Jenis | Fungsi |
|------|-------|--------|
| main.dart | Root | Konfigurasi global & entry point |
| onboarding_page.dart | Stateless | Halaman sambutan |
| home_page.dart | Stateless | Halaman utama + grid produk |
| coffee_detail_page.dart | Stateful | Detail produk dengan pilihan ukuran |
| add_kart.dart | Stateless | Halaman profil |

---

## 🔍 Kesimpulan

Aplikasi Coffee App adalah aplikasi e-commerce sederhana dengan:
- **UI/UX**: Clean dan modern dengan warna orange sebagai accent
- **Navigation**: Push/Pop navigation antara halaman-halaman
- **State Management**: Menggunakan setState untuk perubahan state (sederhana)
- **Widget Structure**: Menggunakan custom widgets (CoffeeCard) untuk reusability

Perjalanan user:
1. Membuka app → Onboarding page
2. Klik "Get Started" → Home page (daftar kopi)
3. Klik kartu kopi → Detail page (lihat harga, rating, pilih ukuran)
4. Klik foto profil → Profile page

---

**Dokumentasi dibuat untuk keperluan laporan dan pemahaman struktur kode.**
