import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_management_app/Components/resource/app_colors.dart';
import 'package:staff_management_app/Components/resource/app_textstyle.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final Color? titleColor;
  final Color fillColor;
  final Color borderColor;
  final double? fontSize;
  final double? buttonWidth;
  final void Function()? onTap;
  final bool isLoading;
  final Widget? icon;
  final Widget? rightIcon;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  const PrimaryButton({
    super.key,
    required this.title,
    this.titleColor,
    this.fillColor = AppColors.primary,
    this.borderColor = AppColors.transparent,
    this.onTap,
    this.isLoading = false,
    this.icon,
    this.rightIcon,
    this.fontSize,
    this.buttonWidth,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        width: buttonWidth,
        padding:
            padding ?? EdgeInsets.symmetric(horizontal: 30.w, vertical: 15.h),
        decoration: BoxDecoration(
          color: fillColor,
          border: Border.all(color: borderColor, width: 2.w),
          borderRadius: borderRadius ?? BorderRadius.circular(10.r),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  height: 20.h,
                  width: 20.h,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      titleColor ?? AppColors.white,
                    ),
                    strokeWidth: 2.0,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[icon!, SizedBox(width: 8.w)],
                    Text(
                      title,
                      style: AppTextStyles.medium.copyWith(
                        fontSize: fontSize ?? 14.sp,
                        fontWeight: FontWeight.w700,
                        color: titleColor ?? AppColors.white,
                      ),
                    ),
                    if (rightIcon != null) ...[
                      SizedBox(width: 8.w),
                      rightIcon!,
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
