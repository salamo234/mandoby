import 'package:flutter/material.dart';
import 'package:mandoubi/screens/LoginScreen.dart';
import 'package:mandoubi/screens/SignUpScreen.dart';
import 'package:mandoubi/screens/welcome.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mandoubi App',
      // إعدادات الثيم (اختياري)
      theme: ThemeData(
        fontFamily: 'MyNastaliqFont', // تطبيق الخط على كامل التطبيق
        primarySwatch: Colors.blue,
      ),

      // هنا يبدأ السحر
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const RegisterScreen(),
      },
    );
  }
}