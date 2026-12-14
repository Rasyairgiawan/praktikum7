import 'package:flutter/material.dart';
import 'praktikum_home.dart';
import 'praktikum_tujuan.dart';
import 'tugas_home.dart';
import 'tugas_tujuan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const MenuUtama(), 
        '/praktikum_home': (context) => const PraktikumHome(),
        '/praktikum_tujuan': (context) => const PraktikumTujuan(),
        '/tugas_home': (context) => const TugasHome(),
        '/tugas_tujuan': (context) => const TugasTujuan(),
      },
    );
  }
}

class MenuUtama extends StatelessWidget {
  const MenuUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Pengujian Modul 7")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/praktikum_home'),
              child: const Text("Buka Praktikum (Percobaan 2)"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/tugas_home'),
              child: const Text("Buka Tugas Praktikum"),
            ),
          ],
        ),
      ),
    );
  }
}