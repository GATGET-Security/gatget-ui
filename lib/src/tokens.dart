import 'package:flutter/widgets.dart';

abstract final class GatgetSpacing {
  static const double xSmall = 4;
  static const double small = 8;
  static const double medium = 16;
  static const double large = 24;
  static const double xLarge = 32;
  static const double xxLarge = 48;
}

abstract final class GatgetRadii {
  static const double small = 8;
  static const double medium = 12;
  static const double large = 18;
  static const double pill = 999;
}

abstract final class GatgetLayout {
  /// Side margin of every page.
  static const double screenMargin = 20;

  /// Reading width on tablets, in landscape and on desktop.
  static const double contentMaxWidth = 640;

  /// Smallest touch target (Material and WCAG 2.5.5).
  static const double touchTarget = 48;

  /// Height of a page header without the status bar.
  static const double headerHeight = 52;
}

/// The type scale. The styles carry no colour, so they take the one around them.
abstract final class GatgetTextStyles {
  static const String sans = 'packages/gatget_ui/PlexSans';
  static const String monospace = 'packages/gatget_ui/PlexMono';

  /// Page title of the main areas.
  static const display = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w700,
    fontSize: 32,
    height: 38 / 32,
    letterSpacing: -0.4,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// Title of a detail page.
  static const title = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w700,
    fontSize: 23,
    height: 29 / 23,
    letterSpacing: -0.2,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// Section heading inside a page.
  static const heading = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w700,
    fontSize: 19,
    height: 25 / 19,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const subheading = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w600,
    fontSize: 17,
    height: 23 / 17,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const body = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 23 / 16,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const bodyStrong = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w600,
    fontSize: 16,
    height: 23 / 16,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const small = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const smallStrong = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 20 / 14,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const caption = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w400,
    fontSize: 12.5,
    height: 17 / 12.5,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const captionStrong = TextStyle(
    fontFamily: sans,
    fontWeight: FontWeight.w600,
    fontSize: 12.5,
    height: 17 / 12.5,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// Output, commands, codes.
  static const mono = TextStyle(
    fontFamily: monospace,
    fontWeight: FontWeight.w500,
    fontSize: 15,
    height: 22 / 15,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static const monoSmall = TextStyle(
    fontFamily: monospace,
    fontWeight: FontWeight.w500,
    fontSize: 13,
    height: 19 / 13,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// Codes to read out or type in.
  static const monoLarge = TextStyle(
    fontFamily: monospace,
    fontWeight: FontWeight.w700,
    fontSize: 21,
    height: 28 / 21,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
  );
}
