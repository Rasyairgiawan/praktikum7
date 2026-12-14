import 'package:flutter/material.dart';

class TugasHome extends StatelessWidget {
  const TugasHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Ini Halaman Home",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                "Banyak aplikasi memiliki beberapa layar untuk menampilkan informasi yang berbeda. Contohnya, ada layar produk, dan ketika pengguna mengklik produk, akan muncul layar dengan detail produk tersebut.",
                style: TextStyle(color: Colors.white, fontSize: 14),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 30),
              const Icon(Icons.home, size: 150, color: Colors.white),
              const SizedBox(height: 30),
              const Text(
                "Pertama, kita perlu membuat dua halaman atau \"routes\" yang ingin kita tampilkan. Selanjutnya, kita gunakan perintah Navigator.push() untuk berpindah dari halaman pertama ke halaman kedua. Ini seperti kita membuka halaman baru. Terakhir, kita bisa kembali dari halaman kedua ke halaman pertama menggunakan Navigator.pop(). Seperti menutup halaman kedua dan kembali ke halaman pertama.",
                style: TextStyle(color: Colors.white, fontSize: 14),
                textAlign: TextAlign.justify,
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/tugas_tujuan');
                },
                child: const Text("Ke Halaman Tujuan >"),
              ),
              const SizedBox(height: 10),
              // Tombol ekstra untuk kembali ke Menu Utama (opsional untuk kemudahan navigasi)
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("< Kembali ke Menu Utama", style: TextStyle(color: Colors.white70)),
              )
            ],
          ),
        ),
      ),
    );
  }
}