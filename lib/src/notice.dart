import 'package:material_ui/material_ui.dart';

import 'badge.dart';
import 'theme.dart';
import 'tokens.dart';

/// Something the user should know here and now, with an optional way out.
class GatgetNotice extends StatelessWidget {
  const GatgetNotice(
    this.text, {
    super.key,
    this.tone = GatgetTone.neutral,
    this.icon,
    this.children = const [],
    this.selectable = false,
  });

  final String text;
  final GatgetTone tone;
  final IconData? icon;

  /// Usually one button.
  final List<Widget> children;

  /// Lets the user copy the text, e.g. an error message.
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final c = context.gatgetColors;
    final (background, iconColor, fallback) = switch (tone) {
      GatgetTone.neutral => (c.sunken, c.text, Icons.info_outline),
      GatgetTone.active => (c.markerSoft, c.text, Icons.info_outline),
      GatgetTone.success => (
        c.successSoft,
        c.success,
        Icons.check_circle_outline,
      ),
      GatgetTone.error => (c.errorSoft, c.error, Icons.error_outline),
    };
    final content = Text(text, style: GatgetTextStyles.small);
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(GatgetRadii.medium),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Icon(icon ?? fallback, size: 20, color: iconColor),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: GatgetSpacing.small,
                children: [
                  Semantics(
                    liveRegion: tone == GatgetTone.error,
                    // Inside another selection area the text belongs to that one.
                    child:
                        selectable &&
                            SelectionContainer.maybeOf(context) == null
                        ? SelectionArea(child: content)
                        : content,
                  ),
                  ...children,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One quiet sentence where a list has no entries.
class GatgetEmpty extends StatelessWidget {
  const GatgetEmpty(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 28),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: GatgetTextStyles.body.copyWith(
        color: context.gatgetColors.textMuted,
      ),
    ),
  );
}
