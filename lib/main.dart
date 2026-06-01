import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'main_navigation.dart';
import 'pbb_page4.dart';
import 'layanan_keliling3.dart';
import 'jadwal_layanan_keliling.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LaPak Bantul',
      initialRoute: '/splash',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const MainNavigation(),
        '/pbb': (context) => const PBBPage(),
        '/layanan-keliling': (context) => const LayananKelilingPage(),
        '/jadwal-layanan': (context) => const JadwalLayananKelilingPage(),
      },
    );
  }
}