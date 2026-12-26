import 'package:material_ui/material_ui.dart';
import 'package:returnit/constants/app_colors.dart';
import 'package:returnit/pages/screens/activity_screen.dart';
import 'package:returnit/pages/screens/browse_screen.dart';
import 'package:returnit/pages/screens/home_screen.dart';
import 'package:returnit/pages/screens/profile_screen.dart';
import 'package:returnit/pages/screens/report_screen.dart';
 
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
 
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}
 
class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
 
  final List<Widget> _tabs = const [
    HomeScreen(),
    BrowseScreen(),
    ReportScreen(),
    ActivityScreen(),
    ProfileScreen(),
  ];
 
  void _openTab(int index) {
    setState(() => _selectedIndex = index);
  }
 
  BottomNavigationBarItem _navItem(int index, IconData? icon, String label) {
    final bool selected = _selectedIndex == index;
    final Color color = selected ? Colors.black : AppColors.grey;
 
    return BottomNavigationBarItem(
      label: label,
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 22,
            child: icon == null ? null : Icon(icon, size: 22, color: color),
          ),
          Text(
            label,
            textScaler: TextScaler.noScaling,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          CircleAvatar(
            radius: 2.5,
            backgroundColor: selected ? AppColors.orange : Colors.transparent,
          ),
        ],
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: _tabs),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: SizedBox(
        width: 54,
        height: 54,
        child: FloatingActionButton(
          onPressed: () => _openTab(2),
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.black,
          shape: const CircleBorder(
            side: BorderSide(color: Colors.white, width: 3),
          ),
          child: const Icon(Icons.add, size: 28),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _openTab,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedFontSize: 0,
        unselectedFontSize: 0,
        items: [
          _navItem(0, Icons.home_outlined, 'Home'),
          _navItem(1, Icons.search, 'Browse'),
          _navItem(2, null, 'Report'),
          _navItem(3, Icons.description_outlined, 'Activity'),
          _navItem(4, Icons.person_outline, 'Profile'),
        ],
      ),
    );
  }
}