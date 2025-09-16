import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:staff_management_app/Components/resource/app_colors.dart';

class GlobalMessage {
  static OverlayEntry? _currentOverlay;

  static void show({
    required BuildContext context,
    required String message,
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
  }) {
    // Remove previous message if still visible
    _currentOverlay?.remove();

    final overlay = Overlay.of(context);
    final animationKey = GlobalKey<_SlideMessageState>();

    final entry = OverlayEntry(
      builder: (_) =>
          SlideMessage(key: animationKey, message: message, isError: isError),
    );

    _currentOverlay = entry;
    overlay.insert(entry);

    // Dismiss after delay with animation
    Future.delayed(duration, () {
      animationKey.currentState?.hide().then((_) {
        entry.remove();
        if (_currentOverlay == entry) _currentOverlay = null;
      });
    });
  }
}

class SlideMessage extends StatefulWidget {
  final String message;
  final bool isError;

  const SlideMessage({super.key, required this.message, required this.isError});

  @override
  State<SlideMessage> createState() => _SlideMessageState();
}

class _SlideMessageState extends State<SlideMessage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: Offset(0, -1),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.forward();
  }

  Future<void> hide() async {
    await _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50.h,
      left: 20.w,
      right: 20.w,
      child: Material(
        color: Colors.transparent,
        child: SlideTransition(
          position: _offsetAnimation,
          child: FadeTransition(
            opacity: _opacityAnimation,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: widget.isError ? Colors.red : AppColors.black,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: widget.isError
                        ? Colors.white.withAlpha(50)
                        : Colors.purple.withAlpha(60),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                widget.message,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
