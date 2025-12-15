import 'package:flutter/material.dart';
import 'card_vertikal.dart';  // import card baru
import 'card_horizontal.dart'; // kasih titik koma di sini

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const Scaffold(
        body: Center(
          child: Column(   // ganti children jadi child: Column
            mainAxisAlignment: MainAxisAlignment.center, // biar di tengah
            children: [
              CardVertical(),
              SizedBox(height: 16), // kasih jarak biar gak nempel
              CardHorizontal(),
            ],
          ),
        ),
      ),
    );
  }
}
