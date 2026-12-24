import 'package:material_ui/material_ui.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/pages/splashscreen_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'DMSans',
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: SplashscreenPage(),
    );
  }
}