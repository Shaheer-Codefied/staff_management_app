import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_management_app/Components/resource/app_assets.dart';
import 'package:staff_management_app/Components/resource/app_routers.dart';
import 'package:staff_management_app/Components/theme_background.dart';
import 'package:staff_management_app/Components/resource/app_colors.dart';
import 'package:staff_management_app/Presentations/auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate to login screen after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        AppRouter.clearStack(context, LoginScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ThemeBackground(
        showGradientLeft1: true,
        showGradientLeft2: true,
        showGradientRight1: true,
        showGradientRight2: true,
        gradientLeft1Alignment: Alignment.topLeft,
        gradientLeft2Alignment: Alignment.topLeft,
        child: Center(
          child: Image.asset(AppAssets.splashLogo, height: 320.h, width: 320.w),
        ),
      ),
    );
  }
}
