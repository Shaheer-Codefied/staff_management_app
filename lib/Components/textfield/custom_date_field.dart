import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:staff_management_app/Components/resource/app_assets.dart';
import 'package:staff_management_app/Components/resource/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:staff_management_app/Components/textfield/priamry_textfield.dart';

class CustomDateField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String labelText;
  final Function(DateTime)? onDateSelected;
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

  const CustomDateField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onDateSelected,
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
  });

  @override
  State<CustomDateField> createState() => _CustomDateFieldState();
}

class _CustomDateFieldState extends State<CustomDateField> {
  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Colors.black),
            ),
            dialogTheme: DialogThemeData(backgroundColor: Colors.black),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final formatted = "${picked.day}/${picked.month}/${picked.year}";
      widget.controller.text = formatted;
      widget.onDateSelected?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _selectDate,
      child: AbsorbPointer(
        child: PrimaryTextField(
          controller: widget.controller,
          hint: widget.hintText,
          label: widget.labelText,
          fillColor: widget.fillColor,
          borderRadius: widget.borderRadius,
          textColor: widget.textColor,
          width: widget.width,
          height: widget.height,
          fontsize: widget.fontSize,
          horizontalPad: widget.horizontalPad,
          verticalPad: widget.verticalPad,
          hasError: widget.hasError,
          readOnly: widget.readOnly,
          isEnabled: widget.isEnabled,
          shadow: widget.shadow,
          prefixIcon: widget.prefixIcon,
          labelIcon: widget.labelIcon,
          suffixIcon: Padding(
            padding: EdgeInsets.all(16.h),
            child: SvgPicture.asset(AppAssets.dateIcon, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}
