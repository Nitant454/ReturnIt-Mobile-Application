import 'package:material_ui/material_ui.dart';

class OnboardingModel {

  final String title;
  final String highlight;
  final String description;
  final String label;

  final IconData mainIcon;
  final IconData floatingIcon;

  OnboardingModel({
    required this.title,
    required this.highlight,
    required this.description,
    required this.label,
    required this.mainIcon,
    required this.floatingIcon,
  });

  // ONBOARDING SCREEN DATA

  static final List<OnboardingModel> onboardingData = [

    // SCREEN 1
    OnboardingModel(
      title: 'Lost something?',
      highlight: 'Let\'s find it.',
      description:
          'Report belongings you have lost or items you have found. '
          'Keep everything organised in one place.',
      label: 'FOUND',
      mainIcon: Icons.inventory_2_rounded,
      floatingIcon: Icons.backpack_rounded,
    ),

    // SCREEN 2
    OnboardingModel(
      title: 'The right match',
      highlight: 'is closer.',
      description:
          'Browse and search reported items by name, category '
          'and location to discover possible matches.',
      label: 'MATCH FOUND',
      mainIcon: Icons.search_rounded,
      floatingIcon: Icons.manage_search_rounded,
    ),

    // SCREEN 3
    OnboardingModel(
      title: 'Verify it.',
      highlight: 'Get it back.',
      description:
          'Submit ownership evidence, get your claim reviewed '
          'and safely recover your belongings.',
      label: 'VERIFIED',
      mainIcon: Icons.verified_user_rounded,
      floatingIcon: Icons.check_rounded,
    ),

  ];
}
