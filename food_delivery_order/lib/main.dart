import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/page/home.dart';
import 'package:food_delivery_order/view/page/login.dart';
import 'package:food_delivery_order/view/page/splash.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: SplashPage()
    );
  }
}