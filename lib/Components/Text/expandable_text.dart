import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class ExpandableText extends StatefulWidget {
  final String text;

  const ExpandableText({super.key, required this.text});

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _isExpanded = false;
  bool _isOverflow = false;

  @override
  void initState() {
    super.initState();
    _checkOverflow();
  }

  void _checkOverflow() {
    final textPainter = TextPainter(
      text: TextSpan(
        text: widget.text,
        style: const TextStyle(fontSize: 10, color: Colors.white),
      ),
      maxLines: 3,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: 250); // Adjust max width if needed

    setState(() {
      _isOverflow = textPainter.didExceedMaxLines;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_isOverflow) {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 13, color: Colors.white),
              children: [
                TextSpan(
                  text: _isExpanded || !_isOverflow
                      ? widget.text
                      : '${widget.text.substring(0, widget.text.length.clamp(0, 250))}...',
                ),
                if (_isOverflow) // Only show "See more" if text overflows 3 lines
                  TextSpan(
                    text: _isExpanded ? ' See less' : ' See more',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.orange, // Change to match your design
                      fontSize: 10,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        setState(() {
                          _isExpanded = !_isExpanded;
                        });
                      },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
