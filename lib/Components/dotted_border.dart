

import 'dart:ui';
import 'package:flutter/material.dart';

class DashedBorderContainer extends StatelessWidget {
  final double width;
  final double borderRadius;
  final double strokeWidth;
  final Color color;
  final Color? fillColor; // ✅ Optional fill color
  final double dashLength;
  final double dashGap;
  final EdgeInsets padding;
  final Widget child;

  const DashedBorderContainer({
    super.key,
    this.width = double.infinity,    required this.child,
    this.borderRadius = 15,
    this.strokeWidth = 1,
    this.color = Colors.black,
    this.fillColor, // ✅
    this.dashLength = 6,
    this.dashGap = 3,
    this.padding = const EdgeInsets.all(0),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(
        borderRadius: borderRadius,
        strokeWidth: strokeWidth,
        color: color,
        fillColor: fillColor, // ✅ pass it
        dashLength: dashLength,
        dashGap: dashGap,
      ),
      child: Container(width: width, padding: padding, child: child),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final double borderRadius;
  final double strokeWidth;
  final Color color;
  final Color? fillColor; // ✅
  final double dashLength;
  final double dashGap;

  _DashedBorderPainter({
    required this.borderRadius,
    required this.strokeWidth,
    required this.color,
    this.fillColor, // ✅
    required this.dashLength,
    required this.dashGap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    // ✅ Fill background first (if color is given)
    if (fillColor != null) {
      final fillPaint = Paint()
        ..color = fillColor!
        ..style = PaintingStyle.fill;
      canvas.drawRRect(rrect, fillPaint);
    }

    // Draw dashed border
    final borderPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final path = Path()..addRRect(rrect);
    final dashPath = Path();

    double distance = 0.0;
    for (PathMetric metric in path.computeMetrics()) {
      while (distance < metric.length) {
        dashPath.addPath(
          metric.extractPath(distance, distance + dashLength),
          Offset.zero,
        );
        distance += dashLength + dashGap;
      }
      distance = 0.0;
    }

    canvas.drawPath(dashPath, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
