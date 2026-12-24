import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/model/onboarding_model.dart';
import 'package:returnit/pages/login_page.dart';
import 'package:returnit/widgets/onboarding_indicator_widget.dart';
import 'package:returnit/widgets/onboarding_slide_widget.dart';
import 'package:returnit/widgets/primary_button_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final List<OnboardingModel> slides = OnboardingModel.onboardingData;

  int currentPage = 0;

  bool get isLastPage => currentPage == slides.length - 1;

  void nextPage() {
    if (isLastPage) {
      goToLogin();
    } else {
      setState(() {
        currentPage++;
      });
    }
  }

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: goToLogin,

                  child: Text(
                    'Skip',
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.grey,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: OnboardingSlide(
                  data: slides[currentPage],
                ),
              ),
              OnboardingIndicatorWidget(
                currentPage: currentPage,
                totalPages: slides.length,
              ),

              const SizedBox(height: 27),
              PrimaryButton(
                text: isLastPage ? 'Get Started' : 'Next',
                icon: Icons.arrow_forward,
                onPressed: nextPage,
              ),

              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.lock_outline,
                    size: 11,
                    color: AppColors.grey,
                  ),

                  const SizedBox(width: 6),
                  Text(
                    'Privacy-first lost & found',
                    style: GoogleFonts.dmSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}
