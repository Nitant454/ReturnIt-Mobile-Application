import 'package:material_ui/material_ui.dart';
import 'package:returnit/constants/app_colors.dart';
 
class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key});
 
  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}
 
class _HomeHeaderState extends State<HomeHeader> {
  bool _hasNewNotification = true;
  bool _hasNewMessage = true;
 
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset('assets/images/returnit_logo.png', width: 70, height: 70),
        const SizedBox(width: 8),
        const Expanded(
          child: Text(
            'RETURNIT',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
        ),
        _roundButton(
          icon: Icons.notifications_none,
          showDot: _hasNewNotification,
          onTap: () => setState(() => _hasNewNotification = false),
        ),
        const SizedBox(width: 10),
        _roundButton(
          icon: Icons.chat_bubble_outline,
          showDot: _hasNewMessage,
          onTap: () => setState(() => _hasNewMessage = false),
        ),
      ],
    );
  }
 
  Widget _roundButton({
    required IconData icon,
    required bool showDot,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white,
            child: Icon(icon, size: 18, color: Colors.black),
          ),
          if (showDot)
            const Positioned(
              top: 2,
              right: 2,
              child: CircleAvatar(radius: 4, backgroundColor: AppColors.orange),
            ),
        ],
      ),
    );
  }
}