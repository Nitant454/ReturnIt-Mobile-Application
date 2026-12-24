import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/model/signup_model.dart';
import 'package:returnit/widgets/auth_header_widget.dart';
import 'package:returnit/widgets/custom_text_field_widget.dart';
import 'package:returnit/widgets/primary_button_widget.dart';
import 'package:returnit/pages/login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _agreedToTerms = false;

  final SignUpModel _signUpModel = SignUpModel(
    firstName: '',
    lastName: '',
    email: '',
    password: '',
  );

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void createAccount() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!_agreedToTerms) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please agree to the Terms of Service and Privacy Policy.',
          ),
        ),
      );

      return;
    }

    // Store information in model
    _signUpModel.firstName = firstNameController.text.trim();
    _signUpModel.lastName = lastNameController.text.trim();
    _signUpModel.email = emailController.text.trim();
    _signUpModel.password = passwordController.text;
    _signUpModel.agreedToTerms = _agreedToTerms;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created successfully! Please sign in.'),
      ),
    );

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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AuthHeader(
                    welcomeText: 'JOIN RETURNIT',
                    titleFirstPart: 'Create your ',
                    titleEmphasis: 'account.',
                    description:
                        'One account works across the ReturnIt '
                        'website and mobile app.',
                  ),

                  const SizedBox(height: 34),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: 'First name',
                          hintText: 'Maya',
                          controller: firstNameController,
                          outlined: true,
                          compact: true,
                          validator: _signUpModel.validateFirstName,
                        ),
                      ),

                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomTextField(
                          label: 'Last name',
                          hintText: 'Kim',
                          controller: lastNameController,
                          outlined: true,
                          compact: true,
                          validator: _signUpModel.validateLastName,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  CustomTextField(
                    label: 'Email address',
                    hintText: 'you@example.com',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: _signUpModel.validateEmail,
                  ),

                  const SizedBox(height: 20),
                  CustomTextField(
                    label: 'Password',
                    hintText: 'At least 8 characters',
                    controller: passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    validator: _signUpModel.validatePassword,

                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },

                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.grey,
                        size: 19,
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,

                        child: Checkbox(
                          value: _agreedToTerms,
                          activeColor: AppColors.orange,

                          onChanged: (value) {
                            setState(() {
                              _agreedToTerms = value ?? false;
                            });
                          },
                        ),
                      ),

                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'I agree to ReturnIt’s Terms of Service, '
                          'Privacy Policy, and community Guidelines.',

                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            color: AppColors.grey,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  PrimaryButton(
                    text: 'Create account',
                    icon: Icons.arrow_forward,
                    onPressed: createAccount,
                  ),

                  const SizedBox(height: 20),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            color: AppColors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },

                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),

                          child: Text(
                            'Sign in',
                            style: GoogleFonts.dmSans(
                              fontSize: 11,
                              color: Colors.deepOrange,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.orange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),


                  const SizedBox(height: 65),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.lock_outline,
                          size: 12,
                          color: AppColors.grey,
                        ),

                        const SizedBox(width: 5),

                        Text(
                          'Your account and evidence are protected.',
                          style: GoogleFonts.dmSans(
                            fontSize: 10,
                            color: AppColors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
