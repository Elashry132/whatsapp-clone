import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/home/home_screen.dart';

import 'package:whatsapp_clone/core/theme/theme_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WhatsApp Clone',
      theme: lightTheme, 
      darkTheme: darkTheme, 
      themeMode: ThemeMode.system, 
      home: const HomeScreen(),
    );
  }
}