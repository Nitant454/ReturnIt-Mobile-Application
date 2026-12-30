// Dummy data shown on the home screen.
class ReportModel {
  final String title;
  final String location;
  final String imagePath;
  final bool isLost;
 
  const ReportModel({
    required this.title,
    required this.location,
    required this.imagePath,
    required this.isLost,
  });
 
  static const List<ReportModel> recentReports = [
    ReportModel(
      title: 'Silver headphones',
      location: 'Sankhamul Park, Kathmandu',
      imagePath: 'assets/images/headphones.png',
      isLost: false,
    ),
    ReportModel(
      title: 'Black leather gym bag',
      location: 'TPW Baneshwor Branch',
      imagePath: 'assets/images/gym_bag.png',
      isLost: true,
    ),
  ];
}
 
class ReturnCaseModel {
  final String title;
  final String category;
  final String status;
  final String imagePath;
  final int currentStep;
 
  const ReturnCaseModel({
    required this.title,
    required this.category,
    required this.status,
    required this.imagePath,
    required this.currentStep,
  });
 
  static const List<String> steps = [
    'Reported',
    'Matched',
    'Claim',
    'Review',
    'Handover',
    'Returned',
  ];
 
  static const ReturnCaseModel activeCase = ReturnCaseModel(
    title: 'Black leather Gym bag',
    category: 'BAGS',
    status: 'AWAITING HANDOVER',
    imagePath: 'assets/images/gym_bag.png',
    currentStep: 4, // counting starts at 0, so this is "Handover"
  );
}