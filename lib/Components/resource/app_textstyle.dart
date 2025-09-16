import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_management_app/Components/resource/app_colors.dart';

class AppTextStyles {
  // Large text style
  static TextStyle get large => TextStyle(
    fontFamily: "Gilroy",
    fontSize: 30.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  // Medium - Poppins
  static TextStyle get medium => TextStyle(
    fontFamily: "Poppins",
    fontSize: 24.sp,
    fontWeight: FontWeight.w500, // corresponds to Medium
    color: AppColors.black,
  );

  // Regular - Poppins
  static TextStyle get regular => TextStyle(
    fontFamily: "Poppins",
    fontSize: 16.sp,
    fontWeight: FontWeight.normal, // corresponds to Regular
    color: AppColors.black,
  );

  // Small - Poppins
  static TextStyle get small => TextStyle(
    fontFamily: "Poppins",
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );
}
