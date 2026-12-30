import 'dart:async';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:returnit/pages/onboarding_page.dart';
import 'package:returnit/theme/app_colors.dart';

class SplashscreenPage extends StatefulWidget {
  const SplashscreenPage({super.key});

  @override
  State<SplashscreenPage> createState() => _SplashscreenPageState();
}

class _SplashscreenPageState extends State<SplashscreenPage> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    _navigationTimer = Timer(const Duration(seconds: 5), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                  child: FittedBox(child: _orbit()),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'RETURNIT',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 6),
              const Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                  children: [
                    TextSpan(text: 'Lost it? '),
                    TextSpan(
                      text: 'Return it.',
                      style: TextStyle(
                        fontFamily: 'DMSerifDisplay',
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w400,
                        color: AppColors.orange,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              ClipRect(
                child: SizedBox(
                  width: 200,
                  height: 140,
                  child: Transform.scale(
                    scale: 3,
                    child: Lottie.asset(
                      'assets/animations/scene.json',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
  Widget _orbit() {
    return SizedBox(
      width: 300,
      height: 370,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _ring(200),
          _ring(290),
          Container(
            width: 136,
            height: 136,
            padding: const EdgeInsets.all(9),
            decoration: const BoxDecoration(
              color: AppColors.navy,
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/returnit_logo.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          _item(120, 6, const Color(0xFF24456B), Icons.wallet, Colors.white),
          _item(20, 35, AppColors.green, Icons.shopping_bag_outlined),
          _item(222, 55, Colors.black, Icons.key_outlined, Colors.white),
          _item(6, 220, const Color(0xFFD9939A), Icons.headphones_outlined),
          _item(214, 255, AppColors.orange, Icons.photo_camera_outlined),
          _item(110, 296, AppColors.green, Icons.smartphone),
        ],
      ),
    );
  }
  Widget _ring(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0x18000000), width: 1.5),
      ),
    );
  }
  Widget _item(
    double left,
    double top,
    Color color,
    IconData icon, [
    Color iconColor = Colors.black,
  ]) {
    return Positioned(
      left: left,
      top: top,
      child: CircleAvatar(
        radius: 31,
        backgroundColor: color,
        child: Icon(icon, size: 30, color: iconColor),
      ),
    );
  }
}
