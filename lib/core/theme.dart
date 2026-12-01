import 'package:flutter/material.dart';

/// Cores do site (Boot-Telegram/static/css/admin.css).
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.ok,
    required this.okSoft,
    required this.warn,
    required this.warnSoft,
    required this.danger,
    required this.dangerSoft,
    required this.info,
    required this.infoSoft,
    required this.money,
    required this.muted,
    required this.border,
    required this.surface2,
    required this.primarySoft,
    required this.series,
  });

  final Color ok, okSoft, warn, warnSoft, danger, dangerSoft, info, infoSoft, money, muted, border, surface2, primarySoft;
  final List<Color> series;

  static const light = AppColors(
    ok: Color(0xFF16A34A),
    okSoft: Color(0xFFECFDF3),
    warn: Color(0xFFD97706),
    warnSoft: Color(0xFFFFFAEB),
    danger: Color(0xFFDC2626),
    dangerSoft: Color(0xFFFEF3F2),
    info: Color(0xFF0284C7),
    infoSoft: Color(0xFFF0F9FF),
    money: Color(0xFF067647),
    muted: Color(0xFF6B7280),
    border: Color(0xFFE4E7EE),
    surface2: Color(0xFFF3F4F8),
    primarySoft: Color(0x175B47F5),
    series: [Color(0xFF257DE0), Color(0xFFF47230), Color(0xFF00B894), Color(0xFFF2A600)],
  );

  /// Modo escuro preto, nada azulado.
  static const dark = AppColors(
    ok: Color(0xFF22C55E),
    okSoft: Color(0x1F22C55E),
    warn: Color(0xFFF59E0B),
    warnSoft: Color(0x1FF59E0B),
    danger: Color(0xFFEF4444),
    dangerSoft: Color(0x1FEF4444),
    info: Color(0xFF38BDF8),
    infoSoft: Color(0x1F38BDF8),
    money: Color(0xFF4ADE80),
    muted: Color(0xFF8C8C8C),
    border: Color(0xFF262626),
    surface2: Color(0xFF181818),
    primarySoft: Color(0x247C6CFF),
    series: [Color(0xFF338CED), Color(0xFFE76624), Color(0xFF00A888), Color(0xFFD28E05)],
  );

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) => t < .5 ? this : (other ?? this);
}

extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}

class AppTheme {
  const AppTheme._();

  static const radius = 12.0;
  static const radiusLg = 14.0;

  static ThemeData light() => _build(
        brightness: Brightness.light,
        primary: const Color(0xFF5B47F5),
        primaryHover: const Color(0xFF4A36E3),
        background: const Color(0xFFF4F5FB),
        surface: const Color(0xFFFFFFFF),
        surface2: const Color(0xFFF3F4F8),
        surface3: const Color(0xFFE9EBF2),
        text: const Color(0xFF111827),
        text2: const Color(0xFF4B5563),
        error: const Color(0xFFDC2626),
        border: const Color(0xFFE4E7EE),
        extra: AppColors.light,
      );

  static ThemeData dark() => _build(
        brightness: Brightness.dark,
        primary: const Color(0xFF7C6CFF),
        primaryHover: const Color(0xFF8F81FF),
        background: const Color(0xFF050505),
        surface: const Color(0xFF111111),
        surface2: const Color(0xFF181818),
        surface3: const Color(0xFF222222),
        text: const Color(0xFFF5F5F5),
        text2: const Color(0xFFB3B3B3),
        error: const Color(0xFFEF4444),
        border: const Color(0xFF262626),
        extra: AppColors.dark,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color primary,
    required Color primaryHover,
    required Color background,
    required Color surface,
    required Color surface2,
    required Color surface3,
    required Color text,
    required Color text2,
    required Color error,
    required Color border,
    required AppColors extra,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: Colors.white,
      primaryContainer: extra.primarySoft,
      onPrimaryContainer: primary,
      secondary: primaryHover,
      onSecondary: Colors.white,
      error: error,
      onError: Colors.white,
      surface: surface,
      onSurface: text,
      onSurfaceVariant: text2,
      surfaceContainerLowest: background,
      surfaceContainerLow: surface,
      surfaceContainer: surface,
      surfaceContainerHigh: surface2,
      surfaceContainerHighest: surface3,
      outline: border,
      outlineVariant: border,
      surfaceTint: Colors.transparent,
    );
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      dividerColor: border,
      extensions: [extra],
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: text),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
          side: BorderSide(color: border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 48),
          shape: shape,
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 48),
          shape: shape,
          side: BorderSide(color: border),
          foregroundColor: text,
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(shape: shape, textStyle: const TextStyle(fontWeight: FontWeight.w600)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide(color: border)),
        enabledBorder:
            OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide(color: border)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius), borderSide: BorderSide(color: primary, width: 1.6)),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusLg)),
      ),
      chipTheme: ChipThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999))),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: extra.primarySoft,
        surfaceTintColor: Colors.transparent,
        height: 66,
        iconTheme: WidgetStateProperty.resolveWith(
            (s) => IconThemeData(color: s.contains(WidgetState.selected) ? primary : text2)),
        labelTextStyle: WidgetStateProperty.resolveWith((s) => TextStyle(
            fontSize: 12,
            fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
            color: s.contains(WidgetState.selected) ? primary : text2)),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: primary,
        unselectedLabelColor: text2,
        indicatorColor: primary,
        dividerColor: border,
        labelStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
      listTileTheme: ListTileThemeData(iconColor: text2, shape: shape),
      snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius))),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusLg)),
      ),
      bottomSheetTheme: BottomSheetThemeData(backgroundColor: surface, surfaceTintColor: Colors.transparent),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primary, linearTrackColor: surface3),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : null),
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? extra.ok : null),
      ),
    );
  }
}
