import 'package:flutter/material.dart';
import 'package:returnit/pages/splashscreen_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashscreenPage(),
    );
  }
}