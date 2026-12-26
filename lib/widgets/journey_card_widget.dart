import 'package:material_ui/material_ui.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/model/report_model.dart';
 
class JourneyCard extends StatelessWidget {
  final ReturnCaseModel data;
 
  const JourneyCard({super.key, required this.data});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  data.imagePath,
                  width: 100,
                  height: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const SizedBox(
                    width: 100,
                    height: 70,
                    child: Icon(Icons.work_outline, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      data.category,
                      style: const TextStyle(
                        color: AppColors.grey,
                        fontSize: 10,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.green,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        data.status,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward, size: 16, color: AppColors.grey),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: List.generate(ReturnCaseModel.steps.length, _buildStep),
          ),
        ],
      ),
    );
  }
 
  // One dot, its lines and its label
  Widget _buildStep(int index) {
    Color dotColor = AppColors.green;
    if (index == data.currentStep) dotColor = AppColors.orange;
    if (index > data.currentStep) dotColor = AppColors.grey;
 
    final bool isFirst = index == 0;
    final bool isLast = index == ReturnCaseModel.steps.length - 1;
 
    return Expanded(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 1,
                  color: isFirst ? Colors.transparent : AppColors.grey,
                ),
              ),
              CircleAvatar(radius: 4, backgroundColor: dotColor),
              Expanded(
                child: Container(
                  height: 1,
                  color: isLast ? Colors.transparent : AppColors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              ReturnCaseModel.steps[index],
              style: TextStyle(
                color: index > data.currentStep ? AppColors.grey : Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
 