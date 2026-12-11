// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';

/// Zinarix Watch's look: flat surfaces, hairline rules instead of shadows,
/// one blue accent, and numbers set in tabular figures like an instrument.
class ZTheme {
  static const blue = Color(0xFF0076FE);

  static ThemeData light() => _build(
    const ColorScheme(
      brightness: Brightness.light,
      primary: blue,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFE3EEFF),
      onPrimaryContainer: Color(0xFF00316B),
      secondary: Color(0xFF3D4148),
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFE7E6E1),
      onSecondaryContainer: Color(0xFF1C1E22),
      tertiary: Color(0xFFB4561B),
      onTertiary: Colors.white,
      error: Color(0xFFC0362C),
      onError: Colors.white,
      surface: Color(0xFFF6F5F1),
      onSurface: Color(0xFF15171A),
      onSurfaceVariant: Color(0xFF5D626A),
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: Color(0xFFFBFAF7),
      surfaceContainer: Color(0xFFFFFFFF),
      surfaceContainerHigh: Color(0xFFEFEDE7),
      surfaceContainerHighest: Color(0xFFE7E5DE),
      outline: Color(0xFFC9C6BD),
      outlineVariant: Color(0xFFE0DED6),
      inverseSurface: Color(0xFF22252A),
      onInverseSurface: Color(0xFFF2F1EC),
    ),
  );

  static ThemeData dark() => _build(
    const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF4A95FF),
      onPrimary: Color(0xFF001A3D),
      primaryContainer: Color(0xFF0F2A4F),
      onPrimaryContainer: Color(0xFFD5E5FF),
      secondary: Color(0xFFB9BDC4),
      onSecondary: Color(0xFF1B1D21),
      secondaryContainer: Color(0xFF2A2D32),
      onSecondaryContainer: Color(0xFFE4E5E7),
      tertiary: Color(0xFFE08A52),
      onTertiary: Color(0xFF2B1300),
      error: Color(0xFFFF7B6E),
      onError: Color(0xFF3A0905),
      surface: Color(0xFF0F1012),
      onSurface: Color(0xFFE9EAEC),
      onSurfaceVariant: Color(0xFF959AA3),
      surfaceContainerLowest: Color(0xFF0A0B0C),
      surfaceContainerLow: Color(0xFF141518),
      surfaceContainer: Color(0xFF17191C),
      surfaceContainerHigh: Color(0xFF1E2024),
      surfaceContainerHighest: Color(0xFF26292D),
      outline: Color(0xFF3A3E44),
      outlineVariant: Color(0xFF26292E),
      inverseSurface: Color(0xFFE9EAEC),
      onInverseSurface: Color(0xFF17191C),
    ),
  );

  static const radius = 6.0;

  static ThemeData _build(ColorScheme cs) {
    final base = ThemeData(colorScheme: cs, useMaterial3: true, brightness: cs.brightness);
    final t = base.textTheme;
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
    final text = t.copyWith(
      headlineMedium: t.headlineMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.6),
      headlineSmall: t.headlineSmall?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.4),
      titleLarge: t.titleLarge?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.2),
      titleMedium: t.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      labelSmall: t.labelSmall?.copyWith(fontWeight: FontWeight.w600, letterSpacing: 1.1),
    );
    return base.copyWith(
      scaffoldBackgroundColor: cs.surface,
      textTheme: text,
      visualDensity: VisualDensity.standard,
      dividerTheme: DividerThemeData(color: cs.outlineVariant, thickness: 1, space: 1),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 16),
        color: cs.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: cs.outlineVariant),
        ),
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        iconColor: cs.onSurfaceVariant,
        subtitleTextStyle: t.bodySmall?.copyWith(color: cs.onSurfaceVariant),
        shape: shape,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: text.titleLarge?.copyWith(color: cs.onSurface),
        shape: Border(bottom: BorderSide(color: cs.outlineVariant)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(shape: shape, padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: shape,
          side: BorderSide(color: cs.outline),
          foregroundColor: cs.onSurface,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(shape: shape)),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surfaceContainerLowest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: cs.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: cs.outline),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: shape,
        side: BorderSide(color: cs.outline),
      ),
      dialogTheme: DialogThemeData(
        shape: shape,
        backgroundColor: cs.surfaceContainer,
        surfaceTintColor: Colors.transparent,
      ),
      snackBarTheme: SnackBarThemeData(behavior: SnackBarBehavior.floating, shape: shape),
      switchTheme: SwitchThemeData(
        trackOutlineColor: WidgetStatePropertyAll(cs.outline),
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? cs.onPrimary : cs.outline,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: cs.primary,
        linearTrackColor: cs.outlineVariant,
        linearMinHeight: 4,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: cs.surfaceContainerLow,
        indicatorColor: cs.primaryContainer,
        indicatorShape: shape,
        selectedIconTheme: IconThemeData(color: cs.primary),
        unselectedIconTheme: IconThemeData(color: cs.onSurfaceVariant),
        selectedLabelTextStyle: t.labelMedium?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w600),
        unselectedLabelTextStyle: t.labelMedium?.copyWith(color: cs.onSurfaceVariant),
      ),
      navigationDrawerTheme: NavigationDrawerThemeData(
        backgroundColor: cs.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        indicatorColor: cs.primaryContainer,
        indicatorShape: shape,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(style: SegmentedButton.styleFrom(shape: shape)),
    );
  }

  /// Big instrument-style figure.
  static TextStyle figure(BuildContext context, {double size = 44}) =>
      Theme.of(context).textTheme.displaySmall!.copyWith(
        fontSize: size,
        height: 1,
        fontWeight: FontWeight.w600,
        letterSpacing: -1.2,
        fontFeatures: const [FontFeature.tabularFigures()],
        color: Theme.of(context).colorScheme.onSurface,
      );

  /// Small caps-style label above a figure or a section.
  static TextStyle label(BuildContext context) =>
      Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
}
