import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'tokens.dart';

enum GatgetButtonVariant { primary, secondary, ghost, danger }

enum GatgetButtonSize { large, medium }

/// One screen has at most one primary button: the next sensible step.
///
/// Without [onPressed] the button is disabled.
class GatgetButton extends StatelessWidget {
  const GatgetButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.variant = GatgetButtonVariant.primary,
    this.size = GatgetButtonSize.large,
    this.icon,
    this.iconAfter,
    this.expanded,
  });

  final String label;
  final VoidCallback? onPressed;
  final GatgetButtonVariant variant;
  final GatgetButtonSize size;
  final IconData? icon;
  final IconData? iconAfter;

  /// For buttons that show or hide something below them.
  final bool? expanded;

  @override
  Widget build(BuildContext context) {
    final c = context.gatgetColors;
    final medium = size == GatgetButtonSize.medium;
    final (background, foreground) = switch (variant) {
      GatgetButtonVariant.primary => (c.ink, c.onInk),
      GatgetButtonVariant.secondary => (c.sunken, c.text),
      GatgetButtonVariant.ghost => (Colors.transparent, c.text),
      GatgetButtonVariant.danger => (c.error, c.onError),
    };
    final button = TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.disabled) &&
                  variant != GatgetButtonVariant.ghost
              ? c.sunken
              : background,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.disabled) ? c.textMuted : foreground,
        ),
        overlayColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.pressed)
              ? foreground.withValues(alpha: 0.16)
              : states.contains(WidgetState.focused)
              ? foreground.withValues(alpha: 0.2)
              : states.contains(WidgetState.hovered)
              ? foreground.withValues(alpha: 0.08)
              : null,
        ),
        textStyle: WidgetStatePropertyAll(
          medium ? GatgetTextStyles.bodyStrong : GatgetTextStyles.subheading,
        ),
        minimumSize: WidgetStatePropertyAll(Size(0, medium ? 48 : 54)),
        padding: WidgetStatePropertyAll(
          medium
              ? const EdgeInsets.symmetric(horizontal: 16, vertical: 10)
              : const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GatgetRadii.medium),
          ),
        ),
        visualDensity: VisualDensity.standard,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: GatgetSpacing.small,
        children: [
          if (icon != null) Icon(icon, size: 20),
          // A long label breaks instead of leaving the screen.
          Flexible(child: Text(label, textAlign: TextAlign.center)),
          if (iconAfter != null) Icon(iconAfter, size: 20),
        ],
      ),
    );
    return expanded == null
        ? button
        : MergeSemantics(
            child: Semantics(expanded: expanded, child: button),
          );
  }
}

/// Icon without text. [label] is what a screen reader says.
class GatgetIconButton extends StatelessWidget {
  const GatgetIconButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
    this.filled = false,
    this.selected,
    this.iconSize = 24,
    this.count = 0,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  /// Quiet round background, for controls that stand alone.
  final bool filled;

  /// For icons that switch something on and off.
  final bool? selected;
  final double iconSize;

  /// Small number at the icon, hidden at 0. Screen readers only get [label], so
  /// the number belongs there as well.
  final int count;

  @override
  Widget build(BuildContext context) {
    final c = context.gatgetColors;
    final button = IconButton(
      onPressed: onPressed,
      tooltip: label,
      isSelected: selected,
      icon: Icon(icon),
      iconSize: iconSize,
      constraints: const BoxConstraints.tightFor(
        width: GatgetLayout.touchTarget,
        height: GatgetLayout.touchTarget,
      ),
      style: IconButton.styleFrom(
        foregroundColor: c.text,
        disabledForegroundColor: c.textMuted,
        backgroundColor: filled ? c.sunken : Colors.transparent,
        disabledBackgroundColor: filled ? c.sunken : Colors.transparent,
        shape: const CircleBorder(),
      ),
    );
    if (count <= 0) return button;
    return Badge(
      backgroundColor: c.marker,
      textColor: c.onMarker,
      offset: const Offset(-6, 6),
      label: ExcludeSemantics(
        child: Text(
          count > 99 ? '99+' : '$count',
          textScaler: TextScaler.noScaling,
        ),
      ),
      child: button,
    );
  }
}

/// Buttons next to each other; they wrap instead of squeezing their label.
class GatgetButtonRow extends StatelessWidget {
  const GatgetButtonRow({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: GatgetSpacing.small,
    runSpacing: GatgetSpacing.small,
    children: children,
  );
}
