import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'resource/app_assets.dart';

class ThemeBackground extends StatelessWidget {
  final Widget child;
  final bool showGradientLeft1;
  final bool showGradientLeft2;
  final bool showGradientRight1;
  final bool showGradientRight2;
  final AlignmentGeometry? gradientLeft1Alignment;
  final AlignmentGeometry? gradientLeft2Alignment;
  final AlignmentGeometry? gradientRight1Alignment;
  final AlignmentGeometry? gradientRight2Alignment;
  final double? gradientLeft1Width;
  final double? gradientLeft1Height;
  final double? gradientLeft2Width;
  final double? gradientLeft2Height;
  final double? gradientRight1Width;
  final double? gradientRight1Height;
  final double? gradientRight2Width;
  final double? gradientRight2Height;

  const ThemeBackground({
    super.key,
    required this.child,
    this.showGradientLeft1 = true,
    this.showGradientLeft2 = true,
    this.showGradientRight1 = false,
    this.showGradientRight2 = false,
    this.gradientLeft1Alignment = Alignment.topLeft,
    this.gradientLeft2Alignment = Alignment.topLeft,
    this.gradientRight1Alignment = Alignment.bottomRight,
    this.gradientRight2Alignment = Alignment.bottomRight,
    this.gradientLeft1Width,
    this.gradientLeft1Height,
    this.gradientLeft2Width,
    this.gradientLeft2Height,
    this.gradientRight1Width,
    this.gradientRight1Height,
    this.gradientRight2Width,
    this.gradientRight2Height,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Gradient Left 1
        if (showGradientLeft1)
          Align(
            alignment: gradientLeft1Alignment!,
            child: Padding(
              padding: EdgeInsets.only(top: 0.h),
              child: Container(
                width: gradientLeft1Width ?? 140.w,
                height: gradientLeft1Height ?? 485.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.gradientLeft1),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),

        // Gradient Left 2
        if (showGradientLeft2)
          Align(
            alignment: gradientLeft2Alignment!,
            child: Padding(
              padding: EdgeInsets.only(top: 0.h),
              child: Container(
                width: gradientLeft2Width ?? 260.w,
                height: gradientLeft2Height ?? 485.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.gradientLeft2),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),

        // Gradient Right 1
        if (showGradientRight1)
          Align(
            alignment: gradientRight1Alignment!,
            child: Padding(
              padding: EdgeInsets.only(bottom: 0.h),
              child: Container(
                width: gradientRight1Width ?? 140.w,
                height: gradientRight1Height ?? 485.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.gradientRIght),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),

        // Gradient Right 2
        if (showGradientRight2)
          Align(
            alignment: gradientRight2Alignment!,
            child: Padding(
              padding: EdgeInsets.only(bottom: 0.h),
              child: Container(
                width: gradientRight2Width ?? 260.w,
                height: gradientRight2Height ?? 485.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.gradientRIght),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),

        // Content
        child,
      ],
    );
  }
}

// Convenience constructors for common use cases
class ThemeBackgroundLeft extends StatelessWidget {
  final Widget child;
  final double? width1;
  final double? height1;
  final double? width2;
  final double? height2;

  const ThemeBackgroundLeft({
    super.key,
    required this.child,
    this.width1,
    this.height1,
    this.width2,
    this.height2,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBackground(
      showGradientLeft1: true,
      showGradientLeft2: true,
      showGradientRight1: false,
      showGradientRight2: false,
      gradientLeft1Width: width1,
      gradientLeft1Height: height1,
      gradientLeft2Width: width2,
      gradientLeft2Height: height2,
      child: child,
    );
  }
}

class ThemeBackgroundRight extends StatelessWidget {
  final Widget child;
  final double? width1;
  final double? height1;
  final double? width2;
  final double? height2;

  const ThemeBackgroundRight({
    super.key,
    required this.child,
    this.width1,
    this.height1,
    this.width2,
    this.height2,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBackground(
      showGradientLeft1: false,
      showGradientLeft2: false,
      showGradientRight1: true,
      showGradientRight2: true,
      gradientRight1Width: width1,
      gradientRight1Height: height1,
      gradientRight2Width: width2,
      gradientRight2Height: height2,
      child: child,
    );
  }
}

class ThemeBackgroundFull extends StatelessWidget {
  final Widget child;
  final double? leftWidth1;
  final double? leftHeight1;
  final double? leftWidth2;
  final double? leftHeight2;
  final double? rightWidth1;
  final double? rightHeight1;
  final double? rightWidth2;
  final double? rightHeight2;

  const ThemeBackgroundFull({
    super.key,
    required this.child,
    this.leftWidth1,
    this.leftHeight1,
    this.leftWidth2,
    this.leftHeight2,
    this.rightWidth1,
    this.rightHeight1,
    this.rightWidth2,
    this.rightHeight2,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBackground(
      showGradientLeft1: true,
      showGradientLeft2: true,
      showGradientRight1: true,
      showGradientRight2: true,
      gradientLeft1Width: leftWidth1,
      gradientLeft1Height: leftHeight1,
      gradientLeft2Width: leftWidth2,
      gradientLeft2Height: leftHeight2,
      gradientRight1Width: rightWidth1,
      gradientRight1Height: rightHeight1,
      gradientRight2Width: rightWidth2,
      gradientRight2Height: rightHeight2,
      child: child,
    );
  }
}
