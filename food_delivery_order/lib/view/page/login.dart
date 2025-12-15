import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/page/register.dart';
import 'package:food_delivery_order/view/widget/bottom_navbar.dart';
import 'package:food_delivery_order/view/widget/my_textfield.dart';

import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 60),

          // Image Logo
          Center(
            child: Image.asset(
              'assets/logoapp.png',
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 60),

          // Text Selamat Datang
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              'Selamat Datang \ndi Food Order',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Text Deskripsi
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              'Nikmati kemudahan memesan \ndari mana saja!',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // TextField Email
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: MyTextfield(
              textHint: 'Email',
              icon: Icons.email,
            ),
          ),

          const SizedBox(height: 15),

          // TextField Password
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: MyTextfield(
              textHint: 'Password',
              icon: Icons.password,
            ),
          ),

          const SizedBox(height: 15),

          // Register
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Row(
              children: [
                const Text('Belum punya akun? '),
                InkWell(
                  onTap: () {
                    Get.to(RegisterPage());
                  },
                  child: const Text(
                    'Register',
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Button Login
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                onPressed: () {
                  Get.to(() => BottomNavbar());
                },
                child: const Text(
                  'Masuk',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}