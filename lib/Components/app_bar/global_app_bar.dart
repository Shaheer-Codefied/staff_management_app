import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../resource/app_assets.dart';
import '../resource/app_colors.dart';

class GlobalAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showDrawer;
  final bool showBackButton;
  final bool showUserProfile;
  final bool showNotification;
  final VoidCallback? onLeadingPressed;
  final VoidCallback? onDrawerPressed;
  final VoidCallback? onUserProfilePressed;
  final VoidCallback? onNotificationPressed;
  final Color? backgroundColor;
  final double? elevation;
  final bool centerTitle;
  final TextStyle? titleStyle;

  const GlobalAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.showDrawer = false,
    this.showBackButton = false,
    this.showUserProfile = true,
    this.showNotification = true,
    this.onLeadingPressed,
    this.onDrawerPressed,
    this.onUserProfilePressed,
    this.onNotificationPressed,
    this.backgroundColor,
    this.elevation,
    this.centerTitle = false,
    this.titleStyle,
  }) : assert(
         !(showDrawer && showBackButton),
         'Cannot show both drawer and back button',
       );

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor ?? AppColors.white,
      elevation: elevation ?? 0,
      centerTitle: centerTitle,
      title: title != null
          ? Text(
              title!,
              style:
                  titleStyle ??
                  TextStyle(
                    color: AppColors.black,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
            )
          : null,
      leading: _buildLeading(),
      actions: _buildActions(),
    );
  }

  Widget? _buildLeading() {
    if (leading != null) {
      return leading;
    }

    if (showDrawer) {
      return GestureDetector(
        onTap: onDrawerPressed ?? () {},
        child: Padding(
          padding: EdgeInsets.all(18.h),
          child: SvgPicture.asset(AppAssets.drawerIcon),
        ),
      );
    }

    if (showBackButton) {
      return GestureDetector(
        onTap: onLeadingPressed ?? () {},
        child: Padding(
          padding: EdgeInsets.all(14.h),
          child: SvgPicture.asset(AppAssets.backArrow),
        ),
      );
    }

    return null;
  }

  List<Widget>? _buildActions() {
    List<Widget> actionWidgets = [];

    // Add custom actions if provided
    if (actions != null) {
      actionWidgets.addAll(actions!);
    }

    // Add default actions if not overridden
    if (showUserProfile || showNotification) {
      actionWidgets.add(
        Padding(
          padding: EdgeInsets.only(right: 18.w),
          child: Row(
            children: [
              if (showUserProfile) ...[
                GestureDetector(
                  onTap: onUserProfilePressed,
                  child: Container(
                    height: 45.h,
                    width: 45.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      border: Border.all(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                      image: const DecorationImage(
                        image: AssetImage(AppAssets.userImg),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                7.horizontalSpace,
              ],
              if (showNotification)
                GestureDetector(
                  onTap: onNotificationPressed,
                  child: SvgPicture.asset(AppAssets.alarmIcon, height: 45.h),
                ),
            ],
          ),
        ),
      );
    }

    return actionWidgets.isNotEmpty ? actionWidgets : null;
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

// Convenience constructors for common use cases
class GlobalAppBarDrawer extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final VoidCallback? onDrawerPressed;
  final VoidCallback? onUserProfilePressed;
  final VoidCallback? onNotificationPressed;
  final Color? backgroundColor;
  final bool centerTitle;
  final TextStyle? titleStyle;

  const GlobalAppBarDrawer({
    super.key,
    this.title,
    this.actions,
    this.onDrawerPressed,
    this.onUserProfilePressed,
    this.onNotificationPressed,
    this.backgroundColor,
    this.centerTitle = false,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GlobalAppBar(
      title: title,
      actions: actions,
      showDrawer: true,
      onDrawerPressed: onDrawerPressed,
      onUserProfilePressed: onUserProfilePressed,
      onNotificationPressed: onNotificationPressed,
      backgroundColor: backgroundColor,
      centerTitle: centerTitle,
      titleStyle: titleStyle,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class GlobalAppBarBack extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed;
  final Color? backgroundColor;
  final bool centerTitle;
  final TextStyle? titleStyle;

  const GlobalAppBarBack({
    super.key,
    this.title,
    this.actions,
    this.onBackPressed,
    this.backgroundColor,
    this.centerTitle = false,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GlobalAppBar(
      title: title,
      actions: actions,
      showBackButton: true,
      onLeadingPressed: onBackPressed,
      backgroundColor: backgroundColor,
      centerTitle: centerTitle,
      titleStyle: titleStyle,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class GlobalAppBarSimple extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool centerTitle;
  final TextStyle? titleStyle;

  const GlobalAppBarSimple({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.centerTitle = false,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    return GlobalAppBar(
      title: title,
      leading: leading,
      actions: actions,
      showUserProfile: false,
      showNotification: false,
      backgroundColor: backgroundColor,
      centerTitle: centerTitle,
      titleStyle: titleStyle,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
