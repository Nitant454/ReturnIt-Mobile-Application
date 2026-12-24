import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:returnit/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool compact;
  final Widget? suffixIcon;
  final TextInputAction textInputAction;
  final bool outlined;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixIcon,
    this.textInputAction = TextInputAction.next,
    this.outlined = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // FIELD LABEL
        Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 12),

        // TEXT FIELD
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          obscureText: obscureText,
          textInputAction: textInputAction,

          style: GoogleFonts.dmSans(fontSize: 13, color: Colors.black),

          decoration: InputDecoration(
            hintText: hintText,

            hintStyle: GoogleFonts.dmSans(
              fontSize: 12,
              color: const Color(0xFFAAAAAA),
              fontWeight: outlined ? FontWeight.bold : FontWeight.normal,
            ),

            filled: true,
            fillColor: outlined ? const Color(0xFFF0F0EC) : Colors.white,

            contentPadding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: compact ? 14 : 21,
            ),

            suffixIcon: suffixIcon,

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: outlined ? const Color(0xFFD0D0CC) : Colors.transparent,
              ),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: outlined ? const Color(0xFFD0D0CC) : Colors.transparent,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
            ),

            errorStyle: GoogleFonts.dmSans(fontSize: 10),
          ),
        ),
      ],
    );
  }
}
