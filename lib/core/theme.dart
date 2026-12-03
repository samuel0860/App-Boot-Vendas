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

  final Color ok,
      okSoft,
      warn,
      warnSoft,
      danger,
      dangerSoft,
      info,
      infoSoft,
      money,
      muted,
      border,
      surface2,
      primarySoft;
  final List<Color> series;

  static const light = AppColors(
    ok: Color(0xFF0B7A3B),
    okSoft: Color(0xFFE6F7EE),
    warn: Color(0xFFA85B00),
    warnSoft: Color(0xFFFFF4E0),
    danger: Color(0xFFC62828),
    dangerSoft: Color(0xFFFDECEC),
    info: Color(0xFF0B6FA8),
    infoSoft: Color(0xFFE6F4FC),
    money: Color(0xFF0B7A3B),
    muted: Color(0xFF55608C),
    border: Color(0xFFDDE3F7),
    surface2: Color(0xFFF4F6FF),
    primarySoft: Color(0x1F0131CD),
    series: [
      Color(0xFF0131CD),
      Color(0xFFFF4FB6),
      Color(0xFF00A888),
      Color(0xFF8FC700),
    ],
  );

  /// Modo escuro no azul vivo da landing page (#0131cd). Cores de status clareadas para manter o contraste sobre o azul.
  static const dark = AppColors(
    ok: Color(0xFF7DFFB0),
    okSoft: Color(0x2E7DFFB0),
    warn: Color(0xFFFFD25A),
    warnSoft: Color(0x2EFFD25A),
    danger: Color(0xFFFFC4C9),
    dangerSoft: Color(0x2EFF6B78),
    info: Color(0xFF9FE0FF),
    infoSoft: Color(0x2E9FE0FF),
    money: Color(0xFFB9FC01),
    muted: Color(0xFFD6DFFF),
    border: Color(0xFF4A6FDD),
    surface2: Color(0xFF2249D3),
    primarySoft: Color(0x29B9FC01),
    series: [
      Color(0xFFB9FC01),
      Color(0xFFFF7AD0),
      Color(0xFFFFFFFF),
      Color(0xFF7FD6FF),
    ],
  );

  /// Fundo preto do fluxograma do bot (igual ao site).
  static const flow = AppColors(
    ok: Color(0xFF7DFFB0),
    okSoft: Color(0x2E7DFFB0),
    warn: Color(0xFFFFD25A),
    warnSoft: Color(0x2EFFD25A),
    danger: Color(0xFFFFC4C9),
    dangerSoft: Color(0x2EFF6B78),
    info: Color(0xFF9FE0FF),
    infoSoft: Color(0x2E9FE0FF),
    money: Color(0xFFB9FC01),
    muted: Color(0xFFA9B1C9),
    border: Color(0xFF262A35),
    surface2: Color(0xFF15181F),
    primarySoft: Color(0x29B9FC01),
    series: [
      Color(0xFFB9FC01),
      Color(0xFFFF7AD0),
      Color(0xFFFFFFFF),
      Color(0xFF7FD6FF),
    ],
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

  // Paleta do site de vendas.
  static const azul = Color(0xFF0131CD);
  static const azulEscuro = Color(0xFF00165E);
  static const azulNoite = Color(0xFF000B33);
  static const limao = Color(0xFFB9FC01);

  static ThemeData light() => _build(
    brightness: Brightness.light,
    primary: azul,
    background: const Color(0xFFF4F6FF),
    surface: const Color(0xFFFFFFFF),
    surface2: const Color(0xFFF4F6FF),
    surface3: const Color(0xFFE8EDFF),
    text: const Color(0xFF0A1233),
    text2: const Color(0xFF3D4A7A),
    error: const Color(0xFFC62828),
    border: const Color(0xFFDDE3F7),
    bar: azul,
    onBar: Colors.white,
    navBar: Colors.white,
    extra: AppColors.light,
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    primary: limao,
    background: azul,
    surface: const Color(0xFF1A46D2),
    surface2: const Color(0xFF2249D3),
    surface3: const Color(0xFF2A52D5),
    text: Colors.white,
    text2: const Color(0xFFEAEEFF),
    error: const Color(0xFFFFC4C9),
    border: const Color(0xFF4A6FDD),
    bar: azul,
    onBar: Colors.white,
    navBar: azulEscuro,
    extra: AppColors.dark,
  );

  /// Mesmas fontes do site: Sora nos títulos (traço firme, letras um pouco coladas) e Inter no texto.
  static TextTheme _text(Color text, Color text2) {
    const sora = 'Sora';
    TextStyle t(double size, FontWeight w, {String? family, Color? color, double spacing = 0}) =>
        TextStyle(fontFamily: family ?? 'Inter', fontSize: size, fontWeight: w, color: color ?? text, letterSpacing: spacing);
    return TextTheme(
      displaySmall: t(32, FontWeight.w800, family: sora, spacing: -.8),
      headlineLarge: t(28, FontWeight.w800, family: sora, spacing: -.7),
      headlineMedium: t(24, FontWeight.w800, family: sora, spacing: -.6),
      headlineSmall: t(20, FontWeight.w800, family: sora, spacing: -.4),
      titleLarge: t(20, FontWeight.w800, family: sora, spacing: -.4),
      titleMedium: t(16, FontWeight.w700, family: sora, spacing: -.2),
      titleSmall: t(14, FontWeight.w700, family: sora, spacing: -.1),
      bodyLarge: t(16, FontWeight.w400, spacing: -.1),
      bodyMedium: t(14, FontWeight.w400, spacing: -.1),
      bodySmall: t(12, FontWeight.w400, color: text2, spacing: -.05),
      labelLarge: t(14, FontWeight.w600, spacing: -.1),
      labelMedium: t(12, FontWeight.w500),
      labelSmall: t(11, FontWeight.w500),
    );
  }

  static ThemeData _build({
    required Brightness brightness,
    required Color primary,
    required Color background,
    required Color surface,
    required Color surface2,
    required Color surface3,
    required Color text,
    required Color text2,
    required Color error,
    required Color border,
    required Color bar,
    required Color onBar,
    required Color navBar,
    required AppColors extra,
  }) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: brightness == Brightness.light ? Colors.white : azulNoite,
      primaryContainer: extra.primarySoft,
      onPrimaryContainer: primary,
      secondary: azul,
      onSecondary: Colors.white,
      error: error,
      onError: brightness == Brightness.light ? Colors.white : azulNoite,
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
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
    const pill = StadiumBorder();
    final isLight = brightness == Brightness.light;
    return ThemeData(
      fontFamily: 'Inter',
      textTheme: _text(text, text2),
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      dividerColor: border,
      extensions: [extra],
      appBarTheme: AppBarTheme(
        backgroundColor: bar,
        foregroundColor: onBar,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: onBar),
        actionsIconTheme: IconThemeData(color: onBar),
        titleTextStyle: TextStyle(
          fontFamily: 'Sora',
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: onBar,
        ),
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
      // Botão principal: pílula limão com texto azul-noite (igual ao site).
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: limao,
          foregroundColor: azulNoite,
          disabledBackgroundColor: surface3,
          disabledForegroundColor: text2,
          minimumSize: const Size(64, 50),
          shape: pill,
          textStyle: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 50),
          shape: pill,
          side: BorderSide(
            color: isLight ? azul : Colors.white.withValues(alpha: .6),
            width: 1.4,
          ),
          foregroundColor: isLight ? azul : Colors.white,
          textStyle: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: shape,
          foregroundColor: isLight ? azul : limao,
          textStyle: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: primary, width: 1.6),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: limao,
        foregroundColor: azulNoite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: navBar,
        indicatorColor: limao,
        surfaceTintColor: Colors.transparent,
        height: 68,
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            color: s.contains(WidgetState.selected)
                ? azulNoite
                : (isLight ? text2 : Colors.white),
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            fontWeight: s.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
            color: s.contains(WidgetState.selected)
                ? (isLight ? azul : limao)
                : (isLight ? text2 : Colors.white),
          ),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        // As abas ficam na barra azul (tela do bot): limão no ativo, branco no resto.
        labelColor: limao,
        unselectedLabelColor: Colors.white.withValues(alpha: .85),
        indicatorColor: limao,
        dividerColor: Colors.transparent,
        labelStyle: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w700,
        ),
      ),
      listTileTheme: ListTileThemeData(iconColor: text2, shape: shape),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: surface3,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? azulNoite : null,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? limao : null,
        ),
        // no claro, limão sobre branco quase não aparece: contorno azul-noite no ligado
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? (brightness == Brightness.light ? azulNoite : limao)
              : null,
        ),
      ),
    );
  }
}
