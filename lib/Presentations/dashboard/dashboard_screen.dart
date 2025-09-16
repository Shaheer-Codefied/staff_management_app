import 'package:flutter/material.dart';
import 'package:staff_management_app/Components/app_bar/global_app_bar.dart';
import 'package:staff_management_app/Components/resource/app_colors.dart';
import 'package:staff_management_app/Components/resource/app_routers.dart';
import 'package:staff_management_app/Components/resource/app_assets.dart';
import '../../Components/bottom_navigation/custom_bottom_navigation.dart';


class DashboardScreen extends StatefulWidget {
  final int initialIndex;

  const DashboardScreen({super.key, this.initialIndex = 0});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late int index;

  @override
  void initState() {
    super.initState();
    index = widget.initialIndex;
  }

  final items = const [
    BottomNavigationItem.image(imagePath: AppAssets.homeIcon, label: 'Home'),
    BottomNavigationItem.image(
      imagePath: AppAssets.closetIcon,
      label: 'Closet',
    ),
    BottomNavigationItem.image(imagePath: AppAssets.tryOnIcon, label: 'Try On'),
    BottomNavigationItem.image(
      imagePath: AppAssets.stylistAiIcon,
      label: 'Stylist AI',
    ),
  ];

  void _handleNavigation(int i) {
    // if (i == 3) {
    //   // Navigate to Stylist AI screen
    //   AppRouter.clearStack(context, StylistAIScreen());
    // } else {
    //   // Update index for other tabs
      setState(() => index = i);
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlobalAppBar(
        showDrawer: false,
        backgroundColor: AppColors.background,
        onUserProfilePressed: () {
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => const ProfileScreen()),
          // );
        },
        onNotificationPressed: () {
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => const NotificationScreen()),
          // );
        },
      ),
      body: Stack(
        children: [
          // Screen content that extends behind bottom nav
          _buildScreen(),

          // Bottom navigation positioned at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomBottomNavigation(
              currentIndex: index,
              onTap: _handleNavigation,
              items: items,
            ),
          ),
        ],
      ),
      // Remove resizeToAvoidBottomInset to prevent white background
      resizeToAvoidBottomInset: false,
    );
  }

  Widget _buildScreen() {
    switch (index) {
      case 0:
        return const SizedBox();
      // case 1:
      //   return const ClosetScreen();
      // case 2:
      //   return const TryOnScreen();
      // case 3:
      //   return const StylistAIScreen();
      default: 
        return const SizedBox();
    }
  }
}
