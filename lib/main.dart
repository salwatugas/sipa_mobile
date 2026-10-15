import 'package:flutter/material.dart';
import 'views/welcome_page.dart';

void main() {
  runApp(const SiPAMobileApp());
}

class SiPAMobileApp extends StatelessWidget {
  const SiPAMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SiPA Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}