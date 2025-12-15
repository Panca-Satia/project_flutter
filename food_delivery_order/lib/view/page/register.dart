import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/widget/bottom_navbar.dart';
import 'package:food_delivery_order/view/widget/my_textfield.dart';

import 'package:get/get.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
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

                // Nama
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: MyTextfield(
                    textHint: 'Nama Lengkap',
                    icon: Icons.person,
                  ),
                ),

                const SizedBox(height: 15),

                // Email
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: MyTextfield(
                    textHint: 'Email',
                    icon: Icons.email,
                  ),
                ),

                const SizedBox(height: 15),

                // Password
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: MyTextfield(
                    textHint: 'Password',
                    icon: Icons.password,
                  ),
                ),

                const SizedBox(height: 15),

                // Konfirmasi Password
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: MyTextfield(
                    textHint: 'Konfirmasi Password',
                    icon: Icons.password,
                  ),
                ),

                const SizedBox(height: 30),

                // Button Daftar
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
                        'Daftar',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  }
}