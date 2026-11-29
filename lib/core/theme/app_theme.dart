import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text.dart';

/// Tema único do app: preto, amarelo e branco.
abstract final class AppTheme {
  static ThemeData claro() {
    final esquema = ColorScheme.fromSeed(seedColor: AppColors.amarelo).copyWith(
      primary: AppColors.amarelo,
      onPrimary: AppColors.preto,
      secondary: AppColors.preto,
      onSecondary: AppColors.branco,
      surface: AppColors.branco,
      onSurface: AppColors.preto,
      error: AppColors.erro,
    );

    const titulo = TextStyle(fontFamily: AppFonts.marca, color: AppColors.preto);

    return ThemeData(
      colorScheme: esquema,
      fontFamily: AppFonts.texto,
      scaffoldBackgroundColor: AppColors.fundo,
      textTheme: const TextTheme(
        headlineMedium: titulo,
        titleLarge: titulo,
        titleMedium: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.preto,
        foregroundColor: AppColors.branco,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: AppFonts.texto,
          fontWeight: FontWeight.w700,
          fontSize: 19,
          color: AppColors.branco,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.preto,
        indicatorColor: AppColors.amarelo,
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(color: s.contains(WidgetState.selected) ? AppColors.preto : AppColors.branco),
        ),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontFamily: AppFonts.texto, color: AppColors.branco, fontSize: 12),
        ),
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: AppColors.preto,
        indicatorColor: AppColors.amarelo,
        selectedIconTheme: IconThemeData(color: AppColors.preto),
        unselectedIconTheme: IconThemeData(color: AppColors.branco),
        selectedLabelTextStyle: TextStyle(
          fontFamily: AppFonts.texto,
          color: AppColors.amarelo,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelTextStyle: TextStyle(fontFamily: AppFonts.texto, color: AppColors.branco),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.amarelo,
        foregroundColor: AppColors.preto,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.amarelo,
          foregroundColor: AppColors.preto,
          minimumSize: const Size(48, 48),
          textStyle: const TextStyle(fontFamily: AppFonts.texto, fontWeight: FontWeight.w700),
        ),
      ),
      // Amarelo sobre branco tem pouco contraste: botões de texto ficam pretos.
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: AppColors.preto)),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(foregroundColor: AppColors.preto, minimumSize: const Size(48, 48)),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
        filled: true,
        fillColor: AppColors.branco,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.branco,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
      ),
    );
  }
}
