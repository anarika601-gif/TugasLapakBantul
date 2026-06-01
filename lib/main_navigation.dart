import 'package:flutter/material.dart';
import 'bottom_nav_bar.dart';
import 'home_page1.dart';
import 'pbb_page4.dart';
import 'kendaraan_page.dart';
import 'usaha_page.dart';
import 'layanan_keliling3.dart';
import 'api_demo_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage1(),
    const PBBPage(),
    const KendaraanPage(),
    const UsahaPage(),
    const LayananKelilingPage(),
    const ApiDemoPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}