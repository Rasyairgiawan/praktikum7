import 'package:flutter/material.dart';

class PraktikumHome extends StatelessWidget {
  const PraktikumHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Home (Praktikum)")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ini Halaman Home', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/praktikum_tujuan');
              },
              child: const Text("Ke Halaman Tujuan"),
            )
          ],
        ),
      ),
    );
  }
}