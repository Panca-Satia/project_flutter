import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:food_delivery_order/view/page/login.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
Widget build(BuildContext context) {
  return SafeArea(
    child: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profil',
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: CircleAvatar(
                  radius: 80,
                  backgroundImage: AssetImage('assets/image.jpg'),
                ),
              ),
            ),

            const SizedBox(height: 50),

            Row(
              children: [
                Icon(Icons.person, size: 35),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Nama', style: TextStyle(fontSize: 20)),
                    Text('Panca Satia Nugraha', style: TextStyle(fontSize: 22)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Icon(Icons.email, size: 35),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Email', style: TextStyle(fontSize: 20)),
                    Text('pancasatianugrahag@gmail.com',
                        style: TextStyle(fontSize: 22)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Icon(Icons.home, size: 35),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Alamat', style: TextStyle(fontSize: 20)),
                    Text('Cianjur, Indonesia',
                        style: TextStyle(fontSize: 22)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 60),

            Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: 100,
                  height: 40,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: () {
                      Get.to(() => LoginPage());
                    },
                    child: const Text(
                      'Logout',
                      style: TextStyle(color: Colors.white),
                    ),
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