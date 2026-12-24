import 'package:material_ui/material_ui.dart';
import 'package:returnit/constants/app_colors.dart';

class OnboardingIndicatorWidget extends StatelessWidget {

  final int currentPage;
  final int totalPages;

  const OnboardingIndicatorWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: List.generate(
        totalPages,
        (index) {

          final bool isActive = currentPage == index;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),

            margin: const EdgeInsets.symmetric(
              horizontal: 4,
            ),

            width: isActive ? 25 : 7,
            height: 7,

            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.orange
                  : const Color(0xFFD5D5D0),

              borderRadius: BorderRadius.circular(10),
            ),
          );
        },
      ),
    );
  }
}
