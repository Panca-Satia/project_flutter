import 'package:aplikasi_rumus_geometri/component/costum_textfild.dart';
import 'package:flutter/material.dart';
import '../controller/formula.dart';
class PersegiPage extends StatefulWidget {
  PersegiPage({super.key});
  @override
  State<PersegiPage> createState() => _PersegiPageState();
}

class _PersegiPageState extends State<PersegiPage> {
  final TextEditingController _panjangController = TextEditingController();
  final TextEditingController _lebarController = TextEditingController();
  final hitungData = Formula();
  double hasil = 0.0;
  void hitung(){
    setState(() {
      double panjang = double.tryParse(_panjangController.text) ?? 0.0;
      double lebar = double.tryParse(_lebarController.text) ?? 0.0;
      hasil = hitungData.hitung(panjang, lebar);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Luas Persegi ")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            CostumTextfield(judul: "panjang", controller: _panjangController,),
            SizedBox(height: 15),
            CostumTextfield(judul: "lebar", controller: _lebarController,),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: hitung,
              child: Text('hitung'),
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(
                  const Color.fromARGB(255, 132, 184, 216),
                ),
              ),
            ),
            SizedBox(height: 15),
            Text(hasil.toString())
          ],
        ),
      ),
    );
  }
}

