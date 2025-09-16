// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:staff_management_app/Components/resource/app_assets.dart';
// import 'package:staff_management_app/Components/resource/app_colors.dart';
// import 'package:staff_management_app/Components/resource/app_textstyle.dart';

// class PrimaryTextField extends StatefulWidget {
//   final bool? hasError, readOnly, isEnabled;
//   final bool isPassword;
//   final bool shadow;

//   final Color? fillColor, fborder, eborder, bordercolor, textColor;

//   final double? width;
//   final double? height;
//   final double? fontsize, borderRadius;
//   final double? horizontalPad, verticalPad;

//   final int? maxlines, minlines, maxCount;

//   final String? label;
//   final String? hint, hintLabel;

//   final FocusNode? focus;
//   final TextInputType? keyboard;
//   final TextInputAction? textInputAction;

//   final TextEditingController? controller;

//   final void Function()? onTap;
//   final void Function(String)? submit, onChanged;
//   final String? Function(String?)? validator;
//   final List<TextInputFormatter>? inputFormatters;

//   final Widget? icon, suffixIcon, prefixIcon, labelIcon;
//   final Widget? trailingAction; // new property
//   final bool showClearButton;

//   const PrimaryTextField({
//     super.key,
//     this.inputFormatters,
//     this.readOnly = false,
//     this.submit,
//     this.maxCount,
//     this.onChanged,
//     this.controller,
//     this.fillColor,
//     this.fontsize,
//     this.hintLabel,
//     this.label,
//     this.hint,
//     this.bordercolor,
//     this.validator,
//     this.icon,
//     this.suffixIcon,
//     this.width,
//     this.isPassword = false,
//     this.prefixIcon,
//     this.labelIcon,
//     this.height,
//     this.hasError,
//     this.maxlines,
//     this.fborder,
//     this.eborder,
//     this.keyboard,
//     this.focus,
//     this.isEnabled,
//     this.onTap,
//     this.textInputAction,
//     this.minlines,
//     this.borderRadius,
//     this.textColor,
//     this.shadow = false,
//     this.horizontalPad,
//     this.verticalPad,
//     this.trailingAction,
//     this.showClearButton = false,
//   });

//   @override
//   State<PrimaryTextField> createState() => _PrimaryTextFieldState();
// }

// class _PrimaryTextFieldState extends State<PrimaryTextField> {
//   bool isObsure = true;
//   @override
//   Widget build(BuildContext context) {
//     double effectiveBorderRadius = widget.borderRadius ?? 10.r;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         widget.label != null
//             ? Padding(
//                 padding: EdgeInsets.only(bottom: 5.h),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 5.w, right: 10.w),
//                       child: Text(widget.label!, style: AppTextStyles.small),
//                     ),
//                     widget.labelIcon ?? const SizedBox(),
//                   ],
//                 ),
//               )
//             : const SizedBox(),
//         Container(
//           width: widget.width,
//           decoration: BoxDecoration(
//             boxShadow: [
//               widget.shadow
//                   ? BoxShadow(
//                       offset: Offset(0, 4.r),
//                       blurRadius: 12.r,
//                       color: AppColors.blackColor.withValues(alpha: .08.r),
//                     )
//                   : BoxShadow(
//                       offset: Offset(0.r, 0),
//                       blurRadius: 0,
//                       color: AppColors.transparentColor,
//                     ),
//             ],
//           ),
//           child: Center(
//             child: TextFormField(
//               maxLength: widget.maxCount,
//               inputFormatters: widget.inputFormatters,
//               validator: widget.validator,
//               textInputAction: widget.textInputAction,
//               readOnly: widget.readOnly ?? false,
//               controller: widget.controller,
//               onTap: widget.onTap,
//               onChanged: widget.onChanged,
//               onTapOutside: (_) => widget.focus?.unfocus(),
//               focusNode: widget.focus,
//               maxLines: widget.maxlines ?? 1,
//               minLines: widget.minlines ?? 1,
//               obscureText: widget.isPassword ? isObsure : false,
//               cursorColor: AppColors.blackColor,
//               keyboardType: widget.keyboard,
//               style: AppTextStyles.regular.copyWith(
//                 color: widget.textColor,
//                 fontWeight: FontWeight.w400,
//                 fontSize: 14.sp,
//               ),

//               decoration: InputDecoration(
//                 counterText: "",
//                 semanticCounterText: "",

//                 floatingLabelBehavior: FloatingLabelBehavior.always,

//                 filled: true,
//                 fillColor: widget.fillColor ?? AppColors.whiteColor,
//                 prefixIcon: widget.prefixIcon,

//                 hintText: widget.hint,
//                 hintStyle: AppTextStyles.regular.copyWith(
//                   fontSize: 14.sp,
//                   color: AppColors.hintTextColor,
//                 ),
//                 labelStyle: AppTextStyles.small,

//                 suffixIcon: widget.isPassword
//                     ? GestureDetector(
//                         onTap: () {
//                           setState(() {
//                             isObsure = !isObsure;
//                           });
//                         },
//                         child: SvgPicture.asset(
//                           isObsure ? AppAssets.logo : AppAssets.logo,
//                           fit: BoxFit.scaleDown,
//                         ),
//                       )
//                     : widget.suffixIcon,

//                 contentPadding: EdgeInsets.symmetric(
//                   horizontal: widget.horizontalPad ?? 14.w,
//                   vertical: widget.verticalPad ?? 14.h,
//                 ),
//                 border: OutlineInputBorder(
//                   borderSide: BorderSide(
//                     color: AppColors.borderColor,
//                     width: 1.w,
//                   ),
//                   borderRadius: BorderRadius.all(
//                     Radius.circular(effectiveBorderRadius),
//                   ),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: BorderSide(
//                     color: AppColors.borderColor,
//                     width: 1.w,
//                   ),
//                   borderRadius: BorderRadius.all(
//                     Radius.circular(effectiveBorderRadius),
//                   ),
//                 ),
//                 errorBorder: OutlineInputBorder(
//                   borderSide: BorderSide(
//                     color: AppColors.borderColor,
//                     width: 1.w,
//                   ),
//                   borderRadius: BorderRadius.all(
//                     Radius.circular(effectiveBorderRadius),
//                   ),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide(
//                     color: AppColors.borderColor,
//                     width: 1.w,
//                   ),
//                   borderRadius: BorderRadius.all(
//                     Radius.circular(effectiveBorderRadius),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         if (widget.hintLabel != null)
//           Padding(
//             padding: EdgeInsets.only(right: 10.w),
//             child: Text(
//               widget.hintLabel!,
//               style: AppTextStyles.medium.copyWith(
//                 fontSize: 12.sp,
//                 color: AppColors.hintTextColor,
//               ),
//             ),
//           ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:staff_management_app/Components/resource/app_assets.dart';
import 'package:staff_management_app/Components/resource/app_colors.dart';
import 'package:staff_management_app/Components/resource/app_textstyle.dart';

class PrimaryTextField extends StatefulWidget {
  final bool? hasError, readOnly, isEnabled;
  final bool isPassword;
  final bool shadow;

  /// Shadow customization
  final Color? shadowColor;
  final Offset? shadowOffset;
  final double? shadowBlurRadius;
  final double? shadowSpreadRadius;

  /// Border customization
  final double? borderRadius;
  final Color? borderColor;
  final double? borderWidth;
  final Color? focusedBorderColor;
  final double? focusedBorderWidth;
  final Color? errorBorderColor;
  final double? errorBorderWidth;
  final Color? enabledBorderColor;
  final double? enabledBorderWidth;

  final Color? fillColor, textColor;

  final double? width;
  final double? height;
  final double? fontsize;
  final double? horizontalPad, verticalPad;

  final int? maxlines, minlines, maxCount;

  final String? label;
  final String? hint, hintLabel;

  final FocusNode? focus;
  final TextInputType? keyboard;
  final TextInputAction? textInputAction;

  final TextEditingController? controller;

  final void Function()? onTap;
  final void Function(String)? submit, onChanged;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;

  final Widget? icon, suffixIcon, prefixIcon, labelIcon;
  final Widget? trailingAction;
  final bool showClearButton;

  const PrimaryTextField({
    super.key,
    this.inputFormatters,
    this.readOnly = false,
    this.submit,
    this.maxCount,
    this.onChanged,
    this.controller,
    this.fillColor,
    this.fontsize,
    this.hintLabel,
    this.label,
    this.hint,
    this.validator,
    this.icon,
    this.suffixIcon,
    this.width,
    this.isPassword = false,
    this.prefixIcon,
    this.labelIcon,
    this.height,
    this.hasError,
    this.maxlines,
    this.keyboard,
    this.focus,
    this.isEnabled,
    this.onTap,
    this.textInputAction,
    this.minlines,
    this.textColor,
    this.horizontalPad,
    this.verticalPad,
    this.trailingAction,
    this.showClearButton = false,

    /// Shadow customization defaults
    this.shadow = false,
    this.shadowColor,
    this.shadowOffset,
    this.shadowBlurRadius,
    this.shadowSpreadRadius,

    /// Border customization defaults
    this.borderRadius,
    this.borderColor,
    this.borderWidth,
    this.focusedBorderColor,
    this.focusedBorderWidth,
    this.errorBorderColor,
    this.errorBorderWidth,
    this.enabledBorderColor,
    this.enabledBorderWidth,
  });

  @override
  State<PrimaryTextField> createState() => _PrimaryTextFieldState();
}

class _PrimaryTextFieldState extends State<PrimaryTextField> {
  bool isObsure = true;

  @override
  Widget build(BuildContext context) {
    double effectiveBorderRadius = widget.borderRadius ?? 10.r;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label above field
        widget.label != null
            ? Padding(
                padding: EdgeInsets.only(bottom: 5.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 5.w, right: 10.w),
                      child: Text(widget.label!, style: AppTextStyles.small),
                    ),
                    widget.labelIcon ?? const SizedBox(),
                  ],
                ),
              )
            : const SizedBox(),

        /// Field with shadow
        Container(
          width: widget.width,
          decoration: BoxDecoration(
            boxShadow: widget.shadow
                ? [
                    BoxShadow(
                      offset: widget.shadowOffset ?? Offset(0, 4.r),
                      blurRadius: widget.shadowBlurRadius ?? 12.r,
                      spreadRadius: widget.shadowSpreadRadius ?? 0,
                      color:
                          widget.shadowColor ??
                          AppColors.black.withValues(alpha: .08.r),
                    ),
                  ]
                : [],
          ),
          child: TextFormField(
            maxLength: widget.maxCount,
            inputFormatters: widget.inputFormatters,
            validator: widget.validator,
            textInputAction: widget.textInputAction,
            readOnly: widget.readOnly ?? false,
            controller: widget.controller,
            onTap: widget.onTap,
            onChanged: widget.onChanged,
            onTapOutside: (_) => widget.focus?.unfocus(),
            focusNode: widget.focus,
            maxLines: widget.maxlines ?? 1,
            minLines: widget.minlines ?? 1,
            obscureText: widget.isPassword ? isObsure : false,
            cursorColor: AppColors.black,
            keyboardType: widget.keyboard,
            style: AppTextStyles.regular.copyWith(
              color: widget.textColor,
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
            ),

            decoration: InputDecoration(
              counterText: "",
              semanticCounterText: "",
              floatingLabelBehavior: FloatingLabelBehavior.always,
              filled: true,
              fillColor: widget.fillColor ?? AppColors.white,
              prefixIcon: widget.prefixIcon,

              hintText: widget.hint,
              hintStyle: AppTextStyles.regular.copyWith(
                fontSize: 14.sp,
                color: AppColors.textHint,
              ),
              labelStyle: AppTextStyles.small,

              suffixIcon: widget.isPassword
                  ? GestureDetector(
                      onTap: () {
                        setState(() {
                          isObsure = !isObsure;
                        });
                      },
                      child: SvgPicture.asset(
                        isObsure ? AppAssets.logo : AppAssets.logo,
                        fit: BoxFit.scaleDown,
                      ),
                    )
                  : widget.suffixIcon,
              prefixIconConstraints: BoxConstraints(
                minWidth: 30.w, // shrink default min
                minHeight: 30.h,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: widget.horizontalPad ?? 14.w,
                vertical: widget.verticalPad ?? 14.h,
              ),

              /// Borders
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? AppColors.border,
                  width: widget.borderWidth ?? 1.w,
                ),
                borderRadius: BorderRadius.circular(effectiveBorderRadius),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.focusedBorderColor ?? AppColors.border,
                  width: widget.focusedBorderWidth ?? 1.w,
                ),
                borderRadius: BorderRadius.circular(effectiveBorderRadius),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.errorBorderColor ?? AppColors.border,
                  width: widget.errorBorderWidth ?? 1.w,
                ),
                borderRadius: BorderRadius.circular(effectiveBorderRadius),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.enabledBorderColor ?? AppColors.border,
                  width: widget.enabledBorderWidth ?? 1.w,
                ),
                borderRadius: BorderRadius.circular(effectiveBorderRadius),
              ),
            ),
          ),
        ),

        /// Bottom hint label
        if (widget.hintLabel != null)
          Padding(
            padding: EdgeInsets.only(right: 10.w, top: 5.h),
            child: Text(
              widget.hintLabel!,
              style: AppTextStyles.medium.copyWith(
                fontSize: 14.sp,
                color: AppColors.textHint,
              ),
            ),
          ),
      ],
    );
  }
}
