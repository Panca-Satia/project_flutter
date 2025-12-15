import 'package:flutter/material.dart';
import 'package:food_delivery_order/view/page/history.dart';
import 'package:food_delivery_order/view/page/home.dart';
import 'package:food_delivery_order/view/page/profile.dart';

import 'package:get/get.dart';

class BottomNavbar extends StatelessWidget {
  final RxInt currentIndex = 0.obs;

  final pages = [
    HomePage(),
    HistoryPage(),
    ProfilePage(),
  ];

  BottomNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: IndexedStack(
        index: currentIndex.value,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex.value,
        onTap: (index) => currentIndex.value = index,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        backgroundColor: Colors.orange,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.work_history), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    ));
  }
}