import 'package:flutter/material.dart';

/// MICE 관광과 홍보기자단 - 컬러풀 & 개성있는 디자인 테마
class AppColors {
  // Primary vibrant palette
  static const Color pink = Color(0xFFFF3D8A);
  static const Color hotPink = Color(0xFFFF2D9E);
  static const Color purple = Color(0xFF9B4DFF);
  static const Color deepPurple = Color(0xFF6C3CE9);
  static const Color orange = Color(0xFFFF8A3D);
  static const Color yellow = Color(0xFFFFC93D);
  static const Color blue = Color(0xFF3D9BFF);
  static const Color skyBlue = Color(0xFF4DD4FF);
  static const Color dark = Color(0xFF1A1533);
  static const Color darkCard = Color(0xFF241D45);
  static const Color background = Color(0xFF120C29);
  static const Color surfaceLight = Color(0xFFF7F5FF);

  // Department theme colors
  static const Color castTeam = Color(0xFFFF3D8A); // 출연팀 - pink
  static const Color castTeamLight = Color(0xFFFFD1E8);
  static const Color filmTeam = Color(0xFF3D9BFF); // 촬영팀 - blue
  static const Color filmTeamLight = Color(0xFFD1EAFF);
  static const Color designTeam = Color(0xFFFFC93D); // 제작팀 - yellow
  static const Color designTeamLight = Color(0xFFFFF0C2);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C3CE9), Color(0xFFFF3D8A), Color(0xFFFF8A3D)],
  );

  static const LinearGradient purplePinkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purple, pink],
  );

  static const LinearGradient ctaGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFFF3D8A), Color(0xFFFF8A3D)],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1A1440), Color(0xFF120C29)],
  );
}

class AppTheme {
  static ThemeData get theme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.purple,
        brightness: Brightness.dark,
        primary: AppColors.pink,
        secondary: AppColors.purple,
        surface: AppColors.darkCard,
      ),
      fontFamily: 'Pretendard',
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displaySmall: const TextStyle(
          fontWeight: FontWeight.w900,
          color: Colors.white,
          letterSpacing: -0.5,
        ),
        headlineMedium: const TextStyle(
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
        headlineSmall: const TextStyle(
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
        titleLarge: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        titleMedium: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        bodyLarge: const TextStyle(color: Colors.white, height: 1.5),
        bodyMedium: const TextStyle(
          color: Color(0xFFD6D0F0),
          height: 1.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 20,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.06),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.pink, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.35)),
      ),
    );
  }
}
