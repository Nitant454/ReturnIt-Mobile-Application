import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/model/onboarding_model.dart';
import 'package:returnit/widgets/onboarding_illustration_widget.dart';

// One onboarding screen: picture, title and description.
class OnboardingSlide extends StatelessWidget {
  final OnboardingModel data;

  const OnboardingSlide({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            OnboardingIllustrationWidget(
              mainIcon: data.mainIcon,
              floatingIcon: data.floatingIcon,
              label: data.label,
            ),
            const SizedBox(height: 28),

            Text(
              'WELCOME TO RETURNIT',
              style: GoogleFonts.dmSans(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
                color: AppColors.orange,
              ),
            ),
            const SizedBox(height: 15),

            // Title: first line is black, second line is orange italic
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(
                    text: '${data.title}\n',
                    style: GoogleFonts.dmSans(
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                      height: 1.3,
                    ),
                  ),
                  TextSpan(
                    text: data.highlight,
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 29,
                      fontStyle: FontStyle.italic,
                      color: AppColors.orange,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Text(
              data.description,
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontSize: 14,
                height: 1.6,
                fontWeight: FontWeight.w500,
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
