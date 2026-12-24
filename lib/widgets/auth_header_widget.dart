import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:returnit/constants/app_colors.dart';

class AuthHeader extends StatelessWidget {
  final String welcomeText;
  final String titleFirstPart;
  final String titleEmphasis;
  final String description;

  const AuthHeader({
    super.key,
    this.welcomeText = 'WELCOME BACK',
    this.titleFirstPart = 'Sign in to ',
    this.titleEmphasis = 'continue.',
    this.description =
        'Manage your reports, matches, claims, and returns.',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // LOGO AND APP NAME
        Row(
          children: [
            Image.asset(
              'assets/images/returnit_logo.png',
              width: 60,
              height: 60,
            ),

            const SizedBox(width: 8),

            Text(
              'RETURNIT',
              style: GoogleFonts.dmSans(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: Colors.black,
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // WELCOME TEXT
        Text(
          welcomeText,
          style: GoogleFonts.dmSans(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: AppColors.orange,
          ),
        ),

        const SizedBox(height: 10),

        // MAIN HEADING
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: titleFirstPart,
                style: GoogleFonts.dmSans(
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                  letterSpacing: -0.8,
                ),
              ),

              TextSpan(
                text: titleEmphasis,
                style: GoogleFonts.dmSerifDisplay(
                  fontSize: 29,
                  fontStyle: FontStyle.italic,
                  color: AppColors.orange,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // DESCRIPTION
        Text(
          description,
          style: GoogleFonts.dmSans(
            fontSize: 12,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
