import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// 배경에 흐릿한 컬러 블롭들을 배치해 컬러풀하고 개성있는 느낌을 주는 위젯
class GradientBlobBackground extends StatelessWidget {
  final Widget child;
  const GradientBlobBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        ),
        Positioned(
          top: -80,
          right: -60,
          child: _blob(220, AppColors.purple.withValues(alpha: 0.35)),
        ),
        Positioned(
          top: 180,
          left: -100,
          child: _blob(200, AppColors.pink.withValues(alpha: 0.25)),
        ),
        Positioned(
          bottom: -60,
          right: -80,
          child: _blob(240, AppColors.orange.withValues(alpha: 0.22)),
        ),
        Positioned(
          bottom: 220,
          left: -60,
          child: _blob(160, AppColors.blue.withValues(alpha: 0.2)),
        ),
        child,
      ],
    );
  }

  Widget _blob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0.0)],
        ),
      ),
    );
  }
}
