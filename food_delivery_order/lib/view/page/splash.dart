import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/page/login.dart';
import 'package:get/get.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
     Get.off(() => LoginPage());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
       child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/image/logoapp.png', fit: BoxFit.cover),
          const SizedBox(height: 16),
          const Text('Food Order', style: TextStyle(fontSize: 14)),
        ],
       ),
      ),
    );
  }
}