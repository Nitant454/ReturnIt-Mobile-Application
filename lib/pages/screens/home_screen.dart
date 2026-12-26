import 'package:material_ui/material_ui.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/model/report_model.dart';
import 'package:returnit/widgets/action_card_widget.dart';
import 'package:returnit/widgets/home_header_widget.dart';
import 'package:returnit/widgets/journey_card_widget.dart';
import 'package:returnit/widgets/report_card_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    final reports = ReportModel.recentReports;
 
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeHeader(),
          const SizedBox(height: 18),
          const Text(
            'Hello, Nitant',
            style: TextStyle(fontSize: 13, color: AppColors.grey, fontWeight: FontWeight.bold),
          ),
          const Text.rich(
            TextSpan(
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              children: [
                TextSpan(text: 'Let’s bring it '),
                TextSpan(
                  text: 'home.',
                  style: TextStyle(
                    fontFamily: 'DMSerifDisplay',
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w400,
                    color: AppColors.orange,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Row(
            children: [
              Expanded(
                child: ActionCard(
                  title: 'I lost it',
                  subtitle: 'Create a lost report', 
                  icon: Icons.search,
                  color: AppColors.orange,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: ActionCard(
                  title: 'I found it',
                  subtitle: 'Help return an item',
                  icon: Icons.star,
                  color: AppColors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'ACTIVE CASE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.grey,
            ),
          ),
          const SizedBox(height: 4),
          _sectionTitle('Your return journey', 'View All',),
          const SizedBox(height: 10),
          const JourneyCard(data: ReturnCaseModel.activeCase),
          const SizedBox(height: 18),
          _sectionTitle('Recent reports', 'See All'),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: ReportCard(report: reports[0])),
              const SizedBox(width: 12),
              Expanded(child: ReportCard(report: reports[1])),
            ],
          ),
        ],
      ),
    );
  }
 
  Widget _sectionTitle(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          action,
          style: const TextStyle(fontSize: 13, color: AppColors.orange, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}