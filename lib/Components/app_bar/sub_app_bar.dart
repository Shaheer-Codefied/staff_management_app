import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../resource/app_assets.dart';
import '../resource/app_colors.dart';
import '../resource/app_textstyle.dart';

class SubAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showBackButton;
  final bool centerTitle;
  final Color? backgroundColor;
  final double? elevation;
  final TextStyle? titleStyle;
  final VoidCallback? onBackPressed;
  final Widget? customBackDestination; // For direct widget navigation
  final VoidCallback? customBackRoute; // For custom routing functions
  final bool extendBodyBehind;

  const SubAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.showBackButton = false,
    this.centerTitle = true,
    this.backgroundColor,
    this.elevation,
    this.titleStyle,
    this.onBackPressed,
    this.customBackDestination,
    this.customBackRoute, // New parameter for routing functions
    this.extendBodyBehind = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: elevation ?? 0,
      automaticallyImplyLeading: false,
      centerTitle: centerTitle,
      leading: _buildLeading(),
      title: title != null ? _buildTitle() : null,
      actions: actions,
    );
  }

  Widget? _buildLeading() {
    if (leading != null) {
      return leading;
    }

    if (showBackButton) {
      return Builder(
        builder: (context) => Padding(
          padding: EdgeInsets.all(14.w),
          child: GestureDetector(
            onTap: () {
              if (onBackPressed != null) {
                onBackPressed!();
              } else if (customBackRoute != null) {
                // Execute custom routing function
                customBackRoute!();
              } else if (customBackDestination != null) {
                // Navigate to custom destination
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => customBackDestination!,
                  ),
                );
              } else {
                // Default back behavior
                Navigator.of(context).pop();
              }
            },
            child: SvgPicture.asset(AppAssets.backBtn),
          ),
        ),
      );
    }

    return null;
  }

  Widget _buildTitle() {
    return Text(
      title!,
      style:
          titleStyle ??
          AppTextStyles.large.copyWith(
            fontSize: 18.sp,
            color: AppColors.black,
            fontWeight: FontWeight.w700,
          ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// Convenience constructors for common use cases
class SubAppBarWithTitle extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final Color? backgroundColor;
  final TextStyle? titleStyle;

  const SubAppBarWithTitle({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SubAppBar(
      title: title,
      leading: leading,
      actions: actions,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor,
      titleStyle: titleStyle,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class SubAppBarWithBack extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final bool centerTitle;
  final Color? backgroundColor;
  final TextStyle? titleStyle;
  final VoidCallback? onBackPressed;
  final Widget? customBackDestination;
  final VoidCallback? customBackRoute; // New parameter

  const SubAppBarWithBack({
    super.key,
    this.title,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor,
    this.titleStyle,
    this.onBackPressed,
    this.customBackDestination,
    this.customBackRoute, // New parameter
  });

  @override
  Widget build(BuildContext context) {
    return SubAppBar(
      title: title,
      actions: actions,
      showBackButton: true,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor,
      titleStyle: titleStyle,
      onBackPressed: onBackPressed,
      customBackDestination: customBackDestination,
      customBackRoute: customBackRoute, // Pass the parameter
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class SubAppBarSimple extends StatelessWidget implements PreferredSizeWidget {
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;

  const SubAppBarSimple({
    super.key,
    this.leading,
    this.actions,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SubAppBar(
      leading: leading,
      actions: actions,
      backgroundColor: backgroundColor,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
