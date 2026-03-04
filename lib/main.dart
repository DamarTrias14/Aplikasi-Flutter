import 'package:flutter/material.dart';
import 'volume_calculator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController angkaController = TextEditingController();
  TextEditingController tinggiController = TextEditingController();

  double hasil = 0;

  void hitungKubus() {
    double angka = double.tryParse(angkaController.text) ?? 0;

    setState(() {
      hasil = volumeKubus(angka);
    });
  }

  void hitungKerucut() {
    double angka = double.tryParse(angkaController.text) ?? 0;
    double tinggi = double.tryParse(tinggiController.text) ?? 0;

    setState(() {
      hasil = volumeKerucut(angka, tinggi);
    });
  }

  void hitungBola() {
    double angka = double.tryParse(angkaController.text) ?? 0;

    setState(() {
      hasil = volumeBola(angka);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kalkulator Volume Bangun Ruang Sederhana")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: angkaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan jari jari",
                border: OutlineInputBorder(),
              ),
            ),

            // TAMBAHAN INPUT TINGGI
            SizedBox(height: 10),

            TextField(
              controller: tinggiController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan tinggi",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: hitungKubus,
              child: Text("Hitung Volume Kubus"),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: hitungBola,
              child: Text("Hitung Volume Bola"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: hitungKerucut,
              child: Text("Hitung Volume kerucut"),
            ),

            SizedBox(height: 20),

            Text("Hasil: $hasil", style: TextStyle(fontSize: 28)),
          ],
        ),
      ),
    );
  }
}
