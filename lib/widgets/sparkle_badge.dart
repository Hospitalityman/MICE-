import 'package:flutter/material.dart';

/// 스티커 느낌의 뱃지 위젯 (컬러풀한 디자인 강조용)
class SparkleBadge extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;

  const SparkleBadge({
    super.key,
    required this.text,
    required this.color,
    this.fontSize = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withValues(alpha: 0.5), width: 1.2),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w800,
          fontSize: fontSize,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
