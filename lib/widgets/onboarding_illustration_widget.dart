import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:returnit/constants/app_colors.dart';

class OnboardingIllustrationWidget extends StatelessWidget {

  final IconData mainIcon;
  final IconData floatingIcon;
  final String label;

  const OnboardingIllustrationWidget({
    super.key,
    required this.mainIcon,
    required this.floatingIcon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: 290,
      height: 270,

      child: Stack(
        alignment: Alignment.center,
        children: [

          // BACKGROUND CIRCLE
          Container(
            width: 205,
            height: 205,

            decoration: const BoxDecoration(
              color: Color(0xFFE6E7E0),
              shape: BoxShape.circle,
            ),
          ),

          // MAIN NAVY CIRCLE
          Container(
            width: 155,
            height: 155,

            decoration: BoxDecoration(
              color: AppColors.navy,
              shape: BoxShape.circle,

              border: Border.all(
                color: Colors.white,
                width: 5,
              ),

              boxShadow: [
                BoxShadow(
                  color: AppColors.navy.withValues(alpha: 0.18),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),

            child: Icon(
              mainIcon,
              color: AppColors.orange,
              size: 75,
            ),
          ),

          // GREEN STATUS LABEL
          Positioned(
            top: 25,
            right: 12,

            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),

              decoration: BoxDecoration(
                color: AppColors.green,
                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.10),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Icon(
                    floatingIcon,
                    size: 13,
                    color: Colors.black,
                  ),

                  const SizedBox(width: 4),

                  Text(
                    label,
                    style: GoogleFonts.dmSans(
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                    ),
                  ),

                ],
              ),
            ),
          ),

          // FLOATING PINK CARD
          Positioned(
            bottom: 22,
            left: 10,

            child: Transform.rotate(
              angle: -0.15,

              child: Container(
                width: 75,
                height: 75,

                decoration: BoxDecoration(
                  color: const Color(0xFFD9939A),
                  borderRadius: BorderRadius.circular(17),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),

                child: Icon(
                  floatingIcon,
                  color: Colors.black,
                  size: 35,
                ),
              ),
            ),
          ),

          // DECORATIVE ORANGE DOT
          Positioned(
            top: 40,
            left: 65,

            child: Container(
              width: 13,
              height: 13,

              decoration: const BoxDecoration(
                color: AppColors.orange,
                shape: BoxShape.circle,
              ),
            ),
          ),

        ],
      ),
    );
  }
}
