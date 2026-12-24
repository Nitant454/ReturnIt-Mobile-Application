import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/pages/onboarding_page.dart';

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

    _navigationTimer = Timer(
      const Duration(seconds: 5),
      () {
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const OnboardingPage(),
          ),
        );
      },
    );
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
        child: LayoutBuilder(
          builder: (context, constraints) {

            final double screenWidth = constraints.maxWidth;
            final double screenHeight = constraints.maxHeight;

            return Stack(
              children: [

                Positioned(
                  left: screenWidth * 0.14,
                  top: screenHeight * 0.13,
                  child: Transform.rotate(
                    angle: -0.16,
                    child: const _FloatingCard(
                      label: 'FOUND',
                      icon: Icons.backpack_rounded,
                      backgroundColor: Color(0xFFD9939A),
                      labelColor: Color(0xFFC9F45B),
                      iconColor: Colors.black,
                      width: 115,
                      height: 115,
                    ),
                  ),
                ),

                Positioned(
                  right: screenWidth * 0.14,
                  top: screenHeight * 0.21,
                  child: Transform.rotate(
                    angle: 0.13,
                    child: const _FloatingCard(
                      label: 'LOST',
                      icon: Icons.search_rounded,
                      backgroundColor: Colors.black,
                      labelColor: Color(0xFFFF6545),
                      iconColor: Colors.white,
                      width: 105,
                      height: 105,
                    ),
                  ),
                ),

                Positioned(
                  right: screenWidth * 0.17,
                  top: screenHeight * 0.10,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.green,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.10),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: Colors.black,
                      size: 27,
                    ),
                  ),
                ),

                Positioned(
                  top: screenHeight * 0.39,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      width: 116,
                      height: 116,
                      decoration: BoxDecoration(
                        color: AppColors.navy,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.navy.withValues(alpha: 0.20),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),

                      child: Stack(
                        alignment: Alignment.center,
                        children: [

                          Transform.rotate(
                            angle: -0.55,
                            child: const Icon(
                              Icons.sell_rounded,
                              color: AppColors.orange,
                              size: 57,
                            ),
                          ),

                          Positioned(
                            top: 19,
                            right: 18,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                color: AppColors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),

                          const Positioned(
                            bottom: 19,
                            right: 23,
                            child: Icon(
                              Icons.refresh_rounded,
                              color: Color(0xFF73C7DC),
                              size: 28,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: screenHeight * 0.59,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      'RETURNIT',
                      style: GoogleFonts.dmSans(
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                        letterSpacing: -0.7,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: screenHeight * 0.65,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: RichText(
                      text: TextSpan(
                        children: [

                          TextSpan(
                            text: 'Lost it? ',
                            style: GoogleFonts.dmSans(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),

                          TextSpan(
                            text: 'Return it.',
                            style: GoogleFonts.dmSerifDisplay(
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                              color: AppColors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: screenHeight * 0.10,
                  left: 0,
                  right: 0,

                  child: Center(
                    child: ClipRect(
                      child: SizedBox(
                        width: 140,
                        height: 100,

                        child: Transform.scale(
                          scale: 3.0,
                          child: Lottie.asset(
                            'assets/animations/scene.json',
                            width: 140,
                            height: 100,
                            fit: BoxFit.contain,
                            repeat: true,
                            animate: true,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: screenHeight * 0.045,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      const Icon(
                        Icons.lock_outline_rounded,
                        size: 10,
                        color: AppColors.grey,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        'Privacy-first lost & found',
                        style: GoogleFonts.dmSans(
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}


class _FloatingCard extends StatelessWidget {

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color labelColor;
  final Color iconColor;
  final double width;
  final double height;

  const _FloatingCard({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.labelColor,
    required this.iconColor,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(19),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.13),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 9,
              vertical: 4,
            ),

            decoration: BoxDecoration(
              color: labelColor,
              borderRadius: BorderRadius.circular(10),
            ),

            child: Text(
              label,
              style: GoogleFonts.dmSans(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: Colors.black,
              ),
            ),
          ),

          const Spacer(),

          Center(
            child: Icon(
              icon,
              color: iconColor,
              size: 30,
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}

