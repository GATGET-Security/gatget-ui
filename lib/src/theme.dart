import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

/// Colour roles. Every colour has exactly one job; text pairs reach WCAG AA.
@immutable
class GatgetColors extends ThemeExtension<GatgetColors> {
  const GatgetColors({
    required this.background,
    required this.surface,
    required this.sunken,
    required this.text,
    required this.textMuted,
    required this.hairline,
    required this.outline,
    required this.ink,
    required this.onInk,
    required this.marker,
    required this.markerSoft,
    required this.onMarker,
    required this.markerRing,
    required this.success,
    required this.successSoft,
    required this.onSuccess,
    required this.error,
    required this.errorSoft,
    required this.onError,
    required this.terminal,
    required this.onTerminal,
    required this.scrim,
  });

  static const light = GatgetColors(
    background: Color(0xFFF4F4F1),
    surface: Color(0xFFFFFFFF),
    sunken: Color(0xFFE9EAE6),
    text: Color(0xFF14171B),
    textMuted: Color(0xFF545B63),
    hairline: Color(0xFFDADBD6),
    outline: Color(0xFF7C838B),
    ink: Color(0xFF14171B),
    onInk: Color(0xFFFFFFFF),
    marker: Color(0xFFFFC61A),
    markerSoft: Color(0xFFFFF0C2),
    onMarker: Color(0xFF14171B),
    markerRing: Color(0xFF14171B),
    success: Color(0xFF0B7340),
    successSoft: Color(0xFFDDF1E5),
    onSuccess: Color(0xFFFFFFFF),
    error: Color(0xFFB3261E),
    errorSoft: Color(0xFFFBE4E1),
    onError: Color(0xFFFFFFFF),
    terminal: Color(0xFF14171B),
    onTerminal: Color(0xFFE9EAE6),
    scrim: Color(0x800F1214),
  );

  static const dark = GatgetColors(
    background: Color(0xFF0F1214),
    surface: Color(0xFF1A1E22),
    sunken: Color(0xFF262C32),
    text: Color(0xFFF2F2EE),
    textMuted: Color(0xFFA9B0B8),
    hairline: Color(0xFF2E343A),
    outline: Color(0xFF7E8791),
    ink: Color(0xFFF2F2EE),
    onInk: Color(0xFF14171B),
    marker: Color(0xFFFFC61A),
    markerSoft: Color(0xFF3D3414),
    onMarker: Color(0xFF14171B),
    markerRing: Color(0xFF8A7018),
    success: Color(0xFF5AD39B),
    successSoft: Color(0xFF12301F),
    onSuccess: Color(0xFF14171B),
    error: Color(0xFFFF9A8C),
    errorSoft: Color(0xFF43201C),
    onError: Color(0xFF14171B),
    terminal: Color(0xFF06080A),
    onTerminal: Color(0xFFE9EAE6),
    scrim: Color(0x9E000000),
  );

  final Color background;
  final Color surface;

  /// Quiet fill for tracks and secondary buttons.
  final Color sunken;
  final Color text;
  final Color textMuted;

  /// Decorative separators only.
  final Color hairline;

  /// Borders that carry meaning, such as inputs: 3:1.
  final Color outline;

  /// Action: primary buttons, the selected option, links.
  final Color ink;
  final Color onInk;

  /// Position and activity: "you are here", "running now".
  final Color marker;
  final Color markerSoft;
  final Color onMarker;

  /// Outer ring of a position dot.
  final Color markerRing;

  /// Results only, like [error].
  final Color success;
  final Color successSoft;
  final Color onSuccess;
  final Color error;
  final Color errorSoft;
  final Color onError;

  /// Command output keeps its dark screen in both schemes.
  final Color terminal;
  final Color onTerminal;

  /// Behind dialogs and sheets.
  final Color scrim;

  @override
  GatgetColors copyWith({
    Color? background,
    Color? surface,
    Color? sunken,
    Color? text,
    Color? textMuted,
    Color? hairline,
    Color? outline,
    Color? ink,
    Color? onInk,
    Color? marker,
    Color? markerSoft,
    Color? onMarker,
    Color? markerRing,
    Color? success,
    Color? successSoft,
    Color? onSuccess,
    Color? error,
    Color? errorSoft,
    Color? onError,
    Color? terminal,
    Color? onTerminal,
    Color? scrim,
  }) => GatgetColors(
    background: background ?? this.background,
    surface: surface ?? this.surface,
    sunken: sunken ?? this.sunken,
    text: text ?? this.text,
    textMuted: textMuted ?? this.textMuted,
    hairline: hairline ?? this.hairline,
    outline: outline ?? this.outline,
    ink: ink ?? this.ink,
    onInk: onInk ?? this.onInk,
    marker: marker ?? this.marker,
    markerSoft: markerSoft ?? this.markerSoft,
    onMarker: onMarker ?? this.onMarker,
    markerRing: markerRing ?? this.markerRing,
    success: success ?? this.success,
    successSoft: successSoft ?? this.successSoft,
    onSuccess: onSuccess ?? this.onSuccess,
    error: error ?? this.error,
    errorSoft: errorSoft ?? this.errorSoft,
    onError: onError ?? this.onError,
    terminal: terminal ?? this.terminal,
    onTerminal: onTerminal ?? this.onTerminal,
    scrim: scrim ?? this.scrim,
  );

  @override
  GatgetColors lerp(GatgetColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return GatgetColors(
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      sunken: mix(sunken, other.sunken),
      text: mix(text, other.text),
      textMuted: mix(textMuted, other.textMuted),
      hairline: mix(hairline, other.hairline),
      outline: mix(outline, other.outline),
      ink: mix(ink, other.ink),
      onInk: mix(onInk, other.onInk),
      marker: mix(marker, other.marker),
      markerSoft: mix(markerSoft, other.markerSoft),
      onMarker: mix(onMarker, other.onMarker),
      markerRing: mix(markerRing, other.markerRing),
      success: mix(success, other.success),
      successSoft: mix(successSoft, other.successSoft),
      onSuccess: mix(onSuccess, other.onSuccess),
      error: mix(error, other.error),
      errorSoft: mix(errorSoft, other.errorSoft),
      onError: mix(onError, other.onError),
      terminal: mix(terminal, other.terminal),
      onTerminal: mix(onTerminal, other.onTerminal),
      scrim: mix(scrim, other.scrim),
    );
  }
}

extension GatgetThemeContext on BuildContext {
  /// The colour roles of the nearest theme. Needs a [GatgetTheme] above.
  GatgetColors get gatgetColors {
    final colors = Theme.of(this).extension<GatgetColors>();
    assert(colors != null, 'Use GatgetTheme.light or GatgetTheme.dark.');
    return colors!;
  }
}

/// Material themes, so that plain Material widgets fit in as well.
abstract final class GatgetTheme {
  static final ThemeData light = _build(Brightness.light, GatgetColors.light);
  static final ThemeData dark = _build(Brightness.dark, GatgetColors.dark);

  static ThemeData _build(Brightness brightness, GatgetColors c) {
    final text = const TextTheme(
      displayLarge: GatgetTextStyles.display,
      displayMedium: GatgetTextStyles.display,
      displaySmall: GatgetTextStyles.display,
      headlineLarge: GatgetTextStyles.display,
      headlineMedium: GatgetTextStyles.title,
      headlineSmall: GatgetTextStyles.title,
      titleLarge: GatgetTextStyles.heading,
      titleMedium: GatgetTextStyles.subheading,
      titleSmall: GatgetTextStyles.bodyStrong,
      bodyLarge: GatgetTextStyles.body,
      bodyMedium: GatgetTextStyles.body,
      bodySmall: GatgetTextStyles.small,
      labelLarge: GatgetTextStyles.bodyStrong,
      labelMedium: GatgetTextStyles.smallStrong,
      labelSmall: GatgetTextStyles.captionStrong,
    ).apply(bodyColor: c.text, displayColor: c.text);

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(GatgetRadii.medium),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      brightness: brightness,
      extensions: [c],
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: c.ink,
        onPrimary: c.onInk,
        primaryContainer: c.sunken,
        onPrimaryContainer: c.text,
        secondary: c.marker,
        onSecondary: c.onMarker,
        secondaryContainer: c.markerSoft,
        onSecondaryContainer: c.text,
        error: c.error,
        onError: c.onError,
        errorContainer: c.errorSoft,
        onErrorContainer: c.error,
        surface: c.surface,
        onSurface: c.text,
        onSurfaceVariant: c.textMuted,
        surfaceContainerLowest: c.surface,
        surfaceContainerLow: c.surface,
        surfaceContainer: c.surface,
        surfaceContainerHigh: c.surface,
        surfaceContainerHighest: c.sunken,
        outline: c.outline,
        outlineVariant: c.hairline,
        surfaceTint: Colors.transparent,
        scrim: c.scrim,
      ),
      scaffoldBackgroundColor: c.background,
      canvasColor: c.background,
      fontFamily: GatgetTextStyles.sans,
      textTheme: text,
      iconTheme: IconThemeData(color: c.text, size: 22),
      // A plain highlight costs less than a ripple on slow devices.
      splashFactory: NoSplash.splashFactory,
      highlightColor: c.text.withValues(alpha: 0.08),
      hoverColor: c.text.withValues(alpha: 0.04),
      focusColor: c.text.withValues(alpha: 0.12),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 4,
        toolbarHeight: GatgetLayout.headerHeight,
        titleTextStyle: GatgetTextStyles.heading.copyWith(color: c.text),
      ),
      dividerTheme: DividerThemeData(color: c.hairline, space: 1, thickness: 1),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surface,
        barrierColor: c.scrim,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(GatgetRadii.large)),
        ),
        titleTextStyle: GatgetTextStyles.heading.copyWith(color: c.text),
        contentTextStyle: GatgetTextStyles.body.copyWith(color: c.textMuted),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        modalBarrierColor: c.scrim,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        // Material adds another 4 inside an outline.
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 12,
        ),
        hintStyle: GatgetTextStyles.body.copyWith(color: c.textMuted),
        errorStyle: GatgetTextStyles.small.copyWith(color: c.error),
        errorMaxLines: 4,
        enabledBorder: border(c.outline),
        disabledBorder: border(c.hairline),
        focusedBorder: border(c.ink, 2),
        errorBorder: border(c.error),
        focusedErrorBorder: border(c.error, 2),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.text,
        selectionHandleColor: c.ink,
        selectionColor: c.marker.withValues(alpha: 0.4),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.ink,
        linearTrackColor: c.sunken,
        refreshBackgroundColor: c.surface,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.ink,
        contentTextStyle: GatgetTextStyles.small.copyWith(color: c.onInk),
        actionTextColor: c.onInk,
        behavior: SnackBarBehavior.floating,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.onInk
              : brightness == Brightness.dark
              ? c.text
              : c.surface,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? c.ink : c.outline,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
    );
  }
}
