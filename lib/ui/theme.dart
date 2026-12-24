// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:material_ui/material_ui.dart';

/// What a figure measures; each has its own printed-ink color.
enum Metric { steps, heart, sleep, calories, spo2, standing }

/// Zinarix Watch's look, taken from watch dials and printed instrument
/// manuals: paper and ink, IBM Plex for words and Plex Mono for figures and
/// labels, hairline rules instead of shadows, square-ish corners, and one
/// vermilion accent used like the seconds hand on a dial. Each kind of
/// measurement has its own muted ink so charts read at a glance.
class ZTheme {
  static const sans = 'Plex';
  static const mono = 'PlexMono';

  static const vermilion = Color(0xFFD4471F);
  static const vermilionDark = Color(0xFFF06A42);

  static const radius = 3.0;

  static ThemeData light() => _build(
    const ColorScheme(
      brightness: Brightness.light,
      // Actions are set in ink; the accent marks where you are and progress.
      primary: Color(0xFF141516),
      onPrimary: Color(0xFFFBFAF6),
      primaryContainer: Color(0xFFE6E2D7),
      onPrimaryContainer: Color(0xFF141516),
      secondary: Color(0xFF3E4043),
      onSecondary: Color(0xFFFBFAF6),
      secondaryContainer: Color(0xFFE9E6DD),
      onSecondaryContainer: Color(0xFF1B1C1E),
      tertiary: vermilion,
      onTertiary: Colors.white,
      tertiaryContainer: Color(0xFFF7DDD3),
      onTertiaryContainer: Color(0xFF5A1A06),
      error: Color(0xFFB3261E),
      onError: Colors.white,
      surface: Color(0xFFF2F0EA),
      onSurface: Color(0xFF141516),
      onSurfaceVariant: Color(0xFF67696D),
      surfaceContainerLowest: Color(0xFFFFFFFF),
      surfaceContainerLow: Color(0xFFEDEAE2),
      surfaceContainer: Color(0xFFFBFAF6),
      surfaceContainerHigh: Color(0xFFE8E5DC),
      surfaceContainerHighest: Color(0xFFDFDBD0),
      outline: Color(0xFFBDB8AB),
      outlineVariant: Color(0xFFDCD8CD),
      inverseSurface: Color(0xFF1C1D1F),
      onInverseSurface: Color(0xFFF2F0EA),
    ),
  );

  static ThemeData dark() => _build(
    const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFEDEBE5),
      onPrimary: Color(0xFF111213),
      primaryContainer: Color(0xFF26282B),
      onPrimaryContainer: Color(0xFFEDEBE5),
      secondary: Color(0xFFB7B8BA),
      onSecondary: Color(0xFF151618),
      secondaryContainer: Color(0xFF232527),
      onSecondaryContainer: Color(0xFFE3E2DE),
      tertiary: vermilionDark,
      onTertiary: Color(0xFF2A0B00),
      tertiaryContainer: Color(0xFF4A1C0D),
      onTertiaryContainer: Color(0xFFFFDBCF),
      error: Color(0xFFFF8A7E),
      onError: Color(0xFF3A0905),
      surface: Color(0xFF0F1011),
      onSurface: Color(0xFFEDEBE5),
      onSurfaceVariant: Color(0xFF9A9C9F),
      surfaceContainerLowest: Color(0xFF0A0A0B),
      surfaceContainerLow: Color(0xFF131416),
      surfaceContainer: Color(0xFF17181A),
      surfaceContainerHigh: Color(0xFF1E1F22),
      surfaceContainerHighest: Color(0xFF26282B),
      outline: Color(0xFF3D4044),
      outlineVariant: Color(0xFF2A2C2F),
      inverseSurface: Color(0xFFEDEBE5),
      onInverseSurface: Color(0xFF17181A),
    ),
  );

  static ThemeData _build(ColorScheme cs) {
    final base = ThemeData(colorScheme: cs, useMaterial3: true, brightness: cs.brightness, fontFamily: sans);
    final t = base.textTheme;
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
    final text = t.copyWith(
      displaySmall: t.displaySmall?.copyWith(fontFamily: mono, fontWeight: FontWeight.w600, letterSpacing: -1),
      headlineMedium: t.headlineMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.8, height: 1.15),
      headlineSmall: t.headlineSmall?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.5, height: 1.2),
      titleLarge: t.titleLarge?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.3),
      titleMedium: t.titleMedium?.copyWith(fontWeight: FontWeight.w500, letterSpacing: -0.1),
      bodyLarge: t.bodyLarge?.copyWith(height: 1.45),
      bodyMedium: t.bodyMedium?.copyWith(height: 1.45),
      labelLarge: t.labelLarge?.copyWith(fontWeight: FontWeight.w500, letterSpacing: 0.1),
      labelSmall: t.labelSmall?.copyWith(
        fontFamily: mono,
        fontWeight: FontWeight.w500,
        fontSize: 11,
        letterSpacing: 1.3,
      ),
    );
    final mutedSmall = text.bodySmall?.copyWith(color: cs.onSurfaceVariant, height: 1.4);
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 2),
        iconColor: cs.onSurfaceVariant,
        titleTextStyle: text.bodyLarge?.copyWith(fontWeight: FontWeight.w500, color: cs.onSurface, height: 1.3),
        subtitleTextStyle: mutedSmall,
        minLeadingWidth: 20,
        horizontalTitleGap: 14,
        shape: shape,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: text.titleLarge?.copyWith(color: cs.onSurface),
        shape: Border(bottom: BorderSide(color: cs.outlineVariant)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: shape,
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: shape,
          minimumSize: const Size(0, 44),
          side: BorderSide(color: cs.outline),
          foregroundColor: cs.onSurface,
          backgroundColor: cs.surfaceContainer,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(shape: shape, foregroundColor: cs.onSurface, textStyle: text.labelLarge),
      ),
      iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(shape: shape)),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surfaceContainer,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: cs.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: cs.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: cs.onSurface, width: 1.4),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: shape,
        side: BorderSide(color: cs.outline),
        backgroundColor: cs.surfaceContainer,
        selectedColor: cs.primaryContainer,
        labelStyle: text.labelLarge?.copyWith(color: cs.onSurface),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius + 1),
          side: BorderSide(color: cs.outlineVariant),
        ),
        backgroundColor: cs.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: text.titleLarge?.copyWith(color: cs.onSurface),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cs.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(radius + 3))),
        showDragHandle: true,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: shape,
        backgroundColor: cs.inverseSurface,
        contentTextStyle: text.bodyMedium?.copyWith(color: cs.onInverseSurface),
      ),
      switchTheme: SwitchThemeData(
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Colors.transparent : cs.outline,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? cs.primary : cs.surfaceContainerHigh,
        ),
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? cs.onPrimary : cs.outline,
        ),
      ),
      checkboxTheme: CheckboxThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2))),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: cs.tertiary,
        linearTrackColor: cs.outlineVariant,
        circularTrackColor: cs.outlineVariant,
        linearMinHeight: 3,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cs.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        indicatorColor: cs.primaryContainer,
        indicatorShape: shape,
        height: 66,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => text.labelMedium?.copyWith(
            fontWeight: s.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w400,
            color: s.contains(WidgetState.selected) ? cs.onSurface : cs.onSurfaceVariant,
          ),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(style: SegmentedButton.styleFrom(shape: shape)),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: cs.inverseSurface, borderRadius: BorderRadius.circular(radius)),
        textStyle: text.bodySmall?.copyWith(color: cs.onInverseSurface),
      ),
    );
  }

  /// The accent: where you are, progress, the one thing to look at.
  static Color accent(BuildContext context) => Theme.of(context).colorScheme.tertiary;

  /// The ink of each kind of measurement.
  static Color metric(BuildContext context, Metric m) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return switch (m) {
      Metric.steps => dark ? const Color(0xFF7FA2F0) : const Color(0xFF2E55C4),
      Metric.heart => dark ? vermilionDark : vermilion,
      Metric.sleep => dark ? const Color(0xFF9C8FE6) : const Color(0xFF5646B0),
      Metric.calories => dark ? const Color(0xFFE0A93C) : const Color(0xFFB27A0C),
      Metric.spo2 => dark ? const Color(0xFF5FC2B8) : const Color(0xFF1C7F78),
      Metric.standing => dark ? const Color(0xFFA6C064) : const Color(0xFF5F7A22),
    };
  }

  /// Big instrument-style figure, in mono with tabular digits.
  static TextStyle figure(BuildContext context, {double size = 44, Color? color}) => TextStyle(
    fontFamily: mono,
    fontSize: size,
    height: 1,
    fontWeight: FontWeight.w500,
    letterSpacing: size >= 32 ? -1.5 : -0.6,
    fontFeatures: const [FontFeature.tabularFigures()],
    color: color ?? Theme.of(context).colorScheme.onSurface,
  );

  /// Small caps label above a figure or a section, in mono.
  static TextStyle label(BuildContext context) =>
      Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);

  /// Small mono text for facts like "84%" or "10:42".
  static TextStyle readout(BuildContext context, {Color? color}) => TextStyle(
    fontFamily: mono,
    fontSize: 12.5,
    height: 1.3,
    fontWeight: FontWeight.w500,
    fontFeatures: const [FontFeature.tabularFigures()],
    color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
  );
}
