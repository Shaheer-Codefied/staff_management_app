import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../resource/app_colors.dart';
import '../resource/app_assets.dart';

class CustomBottomNavigation extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<BottomNavigationItem> items;

  const CustomBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  State<CustomBottomNavigation> createState() => _CustomBottomNavigationState();
}

class _CustomBottomNavigationState extends State<CustomBottomNavigation> {
  late double _targetX;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _targetX = _itemCenterX(
      widget.currentIndex,
      MediaQuery.of(context).size.width,
    );
  }

  @override
  void didUpdateWidget(covariant CustomBottomNavigation oldWidget) {
    super.didUpdateWidget(oldWidget);
    _targetX = _itemCenterX(
      widget.currentIndex,
      MediaQuery.of(context).size.width,
    );
  }

  double _itemCenterX(int i, double width) {
    final count = widget.items.length;
    final cell = width / count;
    return cell * (i + 0.5);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final barH = 64.0;
    final dropR = 26.0;
    final totalHeight = barH + dropR + 12;

    final currentX = _itemCenterX(widget.currentIndex, width);

    return SizedBox(
      height: totalHeight,
      width: double.infinity,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: _targetX, end: currentX),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        builder: (context, notchX, _) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              // Navigation bar with curved top border around selected item
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: barH,
                child: CustomPaint(
                  painter: _CurvedBarPainter(
                    barColor: AppColors.bottomNavBackground.withValues(
                      alpha: AppColors.bottomNavBackgroundOpacity,
                    ),
                    radius: 28,
                    selectedCenterX: notchX,
                    selectedRadius: dropR,
                  ),
                ),
              ),
              // Floating selected circle
              Positioned(
                left: notchX - dropR,
                bottom: barH - 10 - dropR + 4,
                child: Container(
                  height: dropR * 1.75,
                  width: dropR * 1.75,
                  decoration: BoxDecoration(
                    color: AppColors.bottomNavSelectedItem,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset(
                      widget.items[widget.currentIndex].imagePath!,
                      colorFilter: ColorFilter.mode(
                        widget.items[widget.currentIndex].isImage
                            ? AppColors.black
                            : AppColors.bottomNavUnselectedItem.withValues(
                                alpha: 0.7,
                              ),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),

              // Tap targets + labels with more space from top
              Positioned.fill(
                bottom: 8,
                child: Row(
                  children: List.generate(widget.items.length, (i) {
                    final isSel = i == widget.currentIndex;
                    return Expanded(
                      child: InkWell(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () => widget.onTap(i),
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: 38.0,
                            right: 5.w,
                          ), // Increased from 18.0 to 28.0
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (!isSel)
                                widget.items[i].isImage
                                    ? SvgPicture.asset(
                                        widget.items[i].imagePath!,
                                        height: 22.h,
                                        width: 22.w,
                                        colorFilter: ColorFilter.mode(
                                          AppColors.lightGrey,
                                          BlendMode.srcIn,
                                        ),
                                      )
                                    : Icon(
                                        widget.items[i].icon,
                                        color: AppColors.bottomNavUnselectedItem
                                            .withValues(alpha: 0.7),
                                        size: 22,
                                      )
                              else
                                const SizedBox(height: 22),
                              const SizedBox(height: 10),
                              Text(
                                widget.items[i].label,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: isSel
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSel
                                      ? AppColors.bottomNavSelectedItem
                                      : AppColors.bottomNavUnselectedItem
                                            .withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Paints the navigation bar with a curved top border that wraps around the selected circle
class _CurvedBarPainter extends CustomPainter {
  final Color barColor;
  final double radius;
  final double selectedCenterX;
  final double selectedRadius;

  _CurvedBarPainter({
    required this.barColor,
    required this.radius,
    required this.selectedCenterX,
    required this.selectedRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = barColor
      ..style = PaintingStyle.fill;

    final path = Path();

    // Start from bottom-left
    path.moveTo(0, size.height);

    // Bottom edge
    path.lineTo(size.width, size.height);

    // Right edge
    path.lineTo(size.width, 0);

    // Top edge with curve around selected item
    final selectedX = selectedCenterX.clamp(
      selectedRadius + 20,
      size.width - selectedRadius - 20,
    );
    final curveStartX = selectedX - selectedRadius - 15;
    final curveEndX = selectedX + selectedRadius + 15;

    // Top edge before the curve
    path.lineTo(curveEndX, 0);

    // Curve around the selected circle - more circular shape
    // Use more horizontal control points to avoid the heart shape
    final controlPoint1 = Offset(curveEndX - 25, -selectedRadius * 0.12);
    final controlPoint2 = Offset(
      selectedX + selectedRadius * 0.7,
      -selectedRadius * 0.7,
    );
    final controlPoint3 = Offset(
      selectedX - selectedRadius * 1,
      -selectedRadius * 0.8,
    );
    final controlPoint4 = Offset(curveStartX + 20, -selectedRadius * 0.2);

    path.cubicTo(
      controlPoint1.dx,
      controlPoint1.dy,
      controlPoint2.dx,
      controlPoint2.dy,
      selectedX,
      -selectedRadius * 0.8,
    );

    path.cubicTo(
      controlPoint3.dx,
      controlPoint3.dy,
      controlPoint4.dx,
      controlPoint4.dy,
      curveStartX,
      0,
    );

    // Top edge after the curve
    path.lineTo(0, 0);

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _CurvedBarPainter oldDelegate) {
    return oldDelegate.selectedCenterX != selectedCenterX ||
        oldDelegate.barColor != barColor ||
        oldDelegate.selectedRadius != selectedRadius ||
        oldDelegate.radius != radius;
  }
}

class BottomNavigationItem {
  final IconData? icon;
  final String label;
  final String? imagePath;
  final bool isImage;

  const BottomNavigationItem({
    this.icon,
    required this.label,
    this.imagePath,
    this.isImage = false,
  });

  // Constructor for icon-based items
  const BottomNavigationItem.icon({required this.icon, required this.label})
    : imagePath = null,
      isImage = false;

  // Constructor for image-based items
  const BottomNavigationItem.image({
    required this.imagePath,
    required this.label,
  }) : icon = null,
       isImage = true;
}
