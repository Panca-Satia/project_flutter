import 'package:flutter/material.dart';
import '../component/custom_textfield.dart';
import '../controller/formula.dart';

class BalokPage extends StatefulWidget {
  const BalokPage({super.key});

  @override
  State<BalokPage> createState() => _BalokPageState();
}

class _BalokPageState extends State<BalokPage> {
  final TextEditingController _p = TextEditingController();
  final TextEditingController _l = TextEditingController();
  final TextEditingController _t = TextEditingController();

  double hasil = 0.0;

  void hitungVolume() {
    double panjang = double.tryParse(_p.text) ?? 0.0;
    double lebar = double.tryParse(_l.text) ?? 0.0;
    double tinggi = double.tryParse(_t.text) ?? 0.0;

    setState(() {
      hasil = GeometryFormula.volumeBalok(panjang, lebar, tinggi); // pakai class static
    });
  }

  @override
  void dispose() {
    _p.dispose();
    _l.dispose();
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Volume Balok"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  "Masukkan Dimensi Balok",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                CustomTextField(label: "Panjang", controller: _p), // fix name
                const SizedBox(height: 15),
                CustomTextField(label: "Lebar", controller: _l),
                const SizedBox(height: 15),
                CustomTextField(label: "Tinggi", controller: _t),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: hitungVolume,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Hitung Volume",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  "Volume: $hasil",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
