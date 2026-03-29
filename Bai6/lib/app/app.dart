import 'package:flutter/material.dart';
import '../views/register_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bài 6: Form Đăng ký',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4CAF8E)),
        useMaterial3: true,
      ),
      home: const RegisterView(),
    );
  }
}