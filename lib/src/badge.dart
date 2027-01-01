import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'tokens.dart';

/// What a status means. The app maps its own states to these.
enum GatgetTone {
  neutral,

  /// Running now, or "you are here".
  active,
  success,
  error;

  Color background(GatgetColors colors) => switch (this) {
    neutral => colors.sunken,
    active => colors.marker,
    success => colors.successSoft,
    error => colors.errorSoft,
  };

  Color foreground(GatgetColors colors) => switch (this) {
    neutral => colors.textMuted,
    active => colors.onMarker,
    success => colors.success,
    error => colors.error,
  };
}

/// Short status label. The text says it all, the colour only supports it.
class GatgetBadge extends StatelessWidget {
  const GatgetBadge(this.label, {super.key, this.tone = GatgetTone.neutral});

  final String label;
  final GatgetTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.gatgetColors;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.4,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 150),
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: tone.background(colors),
            shape: const StadiumBorder(),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GatgetTextStyles.captionStrong.copyWith(
                color: tone.foreground(colors),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
