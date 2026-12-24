import 'package:material_ui/material_ui.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/model/login_model.dart';
import 'package:returnit/pages/dashboard_page.dart';
import 'package:returnit/pages/signup_page.dart';
import 'package:returnit/widgets/auth_header_widget.dart';
import 'package:returnit/widgets/custom_text_field_widget.dart';
import 'package:returnit/widgets/primary_button_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _keepSignedIn = false;

  final LoginModel _logInModel = LoginModel(email: '', password: '');

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }


  void signIn() {

    // Check whether the form is valid
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Store entered information in the model
    _logInModel.email = emailController.text.trim();
    _logInModel.password = passwordController.text;
    _logInModel.keepSignedIn = _keepSignedIn;

    // Print login information for testing
    debugPrint('Login successful (temporary)');
    debugPrint('Email: ${_logInModel.email}');

    // Navigate to Dashboard
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardPage(),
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
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADER
                  const AuthHeader(),

                  const SizedBox(height: 30),

                  // EMAIL FIELD
                  CustomTextField(
                    label: 'Email address',
                    hintText: 'you@example.com',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: _logInModel.validateEmail,
                  ),

                  const SizedBox(height: 32),

                  // PASSWORD FIELD
                  CustomTextField(
                    label: 'Password',
                    hintText: 'Enter your password',
                    controller: passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    validator: _logInModel.validatePassword,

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

                  const SizedBox(height: 12),

                  // FORGOT PASSWORD
                  Align(
                    alignment: Alignment.centerRight,

                    child: GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('forgot password'),
                          ),
                        );
                      },

                      child: Text(
                        'FORGOT PASSWORD?',
                        style: TextStyle(
                          color: AppColors.orange,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // KEEP ME SIGNED IN
                  Row(
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,

                        child: Checkbox(
                          value: _keepSignedIn,
                          activeColor: AppColors.orange,

                          onChanged: (value) {
                            setState(() {
                              _keepSignedIn = value ?? false;
                            });
                          },
                        ),
                      ),

                      const SizedBox(width: 8),

                      const Text(
                        'Keep me signed in on this device',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // SIGN IN BUTTON
                  PrimaryButton(
                    text: 'Sign in',
                    icon: Icons.arrow_forward,
                    onPressed: signIn,
                  ),

                  const SizedBox(height: 20),

                  
                  // CREATE ACCOUNT
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        const Text(
                          'New to ReturnIt? ',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.grey,
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignUpPage(),
                              ),
                            );
                          },

                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),

                          child: const Text(
                            'Create an account',
                            style: TextStyle(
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

                  // SECURITY MESSAGE
                  const Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock_outline, size: 12, color: AppColors.grey),

                        SizedBox(width: 5),

                        Text(
                          'Your account and evidence are protected.',
                          style: TextStyle(
                            color: AppColors.grey,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
