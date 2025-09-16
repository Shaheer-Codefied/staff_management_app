import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:staff_management_app/Components/resource/app_colors.dart';
import 'package:staff_management_app/Components/resource/app_textstyle.dart';

class CustomPhoneField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String labelText;
  final Function(PhoneNumber)? onPhoneChanged;
  final Color? fillColor;
  final double? borderRadius;
  final Color? borderColor;
  final Color? textColor;
  final Color? hintColor;
  final double? width;
  final double? height;
  final double? fontSize;
  final double? horizontalPad;
  final double? verticalPad;
  final bool? hasError;
  final bool? readOnly;
  final bool? isEnabled;
  final bool shadow;
  final Widget? prefixIcon;
  final Widget? labelIcon;
  final String? initialCountry;

  const CustomPhoneField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onPhoneChanged,
    this.fillColor,
    this.borderRadius,
    this.borderColor,
    this.textColor,
    this.hintColor,
    required this.labelText,
    this.width,
    this.height,
    this.fontSize,
    this.horizontalPad,
    this.verticalPad,
    this.hasError,
    this.readOnly,
    this.isEnabled,
    this.shadow = false,
    this.prefixIcon,
    this.labelIcon,
    this.initialCountry,
  });

  @override
  State<CustomPhoneField> createState() => _CustomPhoneFieldState();
}

class _CustomPhoneFieldState extends State<CustomPhoneField> {
  String initialCountry = 'US';
  PhoneNumber number = PhoneNumber(isoCode: 'US');

  @override
  void initState() {
    super.initState();
    initialCountry = widget.initialCountry ?? 'US';

    // Initialize with existing phone number if controller has text
    if (widget.controller.text.isNotEmpty) {
      number = PhoneNumber(
        isoCode: initialCountry,
        phoneNumber: widget.controller.text,
      );
    } else {
      number = PhoneNumber(isoCode: initialCountry);
    }
  }

  @override
  Widget build(BuildContext context) {
    double effectiveBorderRadius = widget.borderRadius ?? 10.r;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.labelText.isNotEmpty
            ? Padding(
                padding: EdgeInsets.only(bottom: 5.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 5.w, right: 10.w),
                      child: Text(widget.labelText, style: AppTextStyles.small),
                    ),
                    widget.labelIcon ?? const SizedBox(),
                  ],
                ),
              )
            : const SizedBox(),
        Container(
          width: widget.width,
          decoration: BoxDecoration(
            boxShadow: [
              widget.shadow
                  ? BoxShadow(
                      offset: Offset(0, 4.r),
                      blurRadius: 12.r,
                      color: AppColors.black.withValues(alpha: .08.r),
                    )
                  : BoxShadow(
                      offset: Offset(0.r, 0),
                      blurRadius: 0,
                      color: AppColors.transparent,
                    ),
            ],
          ),
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                color: widget.fillColor ?? AppColors.white,
                borderRadius: BorderRadius.circular(effectiveBorderRadius),
                border: Border.all(color: AppColors.border, width: 1.w),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  inputDecorationTheme: InputDecorationTheme(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: widget.horizontalPad ?? 14.w,
                      vertical: widget.verticalPad ?? 14.h,
                    ),
                  ),
                ),
                child: InternationalPhoneNumberInput(
                  onInputChanged: (PhoneNumber number) {
                    widget.controller.text = number.phoneNumber ?? '';
                    widget.onPhoneChanged?.call(number);
                  },
                  onInputValidated: (bool value) {
                    // Handle validation if needed
                  },
                  selectorConfig: const SelectorConfig(
                    selectorType: PhoneInputSelectorType.DROPDOWN,
                    showFlags: true,
                    useEmoji: false,
                  ),
                  ignoreBlank: false,
                  autoValidateMode: AutovalidateMode.disabled,
                  selectorTextStyle: AppTextStyles.regular.copyWith(
                    color: widget.textColor ?? AppColors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: (widget.fontSize ?? 12.sp) - 1.sp,
                  ),
                  initialValue: number,
                  formatInput: true,
                  keyboardType: TextInputType.phone,
                  inputDecoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: AppTextStyles.regular.copyWith(
                      fontSize: widget.fontSize ?? 12.sp,
                      color: widget.hintColor ?? AppColors.textHint,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: widget.horizontalPad ?? 14.w,
                      vertical: widget.verticalPad ?? 14.h,
                    ),
                    prefixIcon: widget.prefixIcon,
                  ),
                  textStyle: AppTextStyles.regular.copyWith(
                    color: widget.textColor ?? AppColors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: widget.fontSize ?? 12.sp,
                  ),
                  cursorColor: AppColors.black,
                  inputBorder: InputBorder.none,
                  searchBoxDecoration: InputDecoration(
                    hintText: 'Search country',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        effectiveBorderRadius,
                      ),
                    ),
                  ),
                  spaceBetweenSelectorAndTextField: 0,
                  locale: 'en',
                  countries: const [
                    'US',
                    'CA',
                    'GB',
                    'AU',
                    'IN',
                    'DE',
                    'FR',
                    'IT',
                    'ES',
                    'BR',
                    'MX',
                    'JP',
                    'KR',
                    'CN',
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
