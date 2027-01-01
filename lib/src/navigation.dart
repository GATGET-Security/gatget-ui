import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'tokens.dart';

@immutable
class GatgetDestination {
  const GatgetDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Main areas of an app, for [Scaffold.bottomNavigationBar].
class GatgetNavigationBar extends StatelessWidget {
  const GatgetNavigationBar({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final List<GatgetDestination> destinations;
  final int selectedIndex;

  /// Also called for the current area, e.g. to scroll it to the top.
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final c = context.gatgetColors;
    return Material(
      shape: Border(top: BorderSide(color: c.hairline)),
      color: c.surface,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 6),
        child: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: GatgetLayout.contentMaxWidth,
              ),
              child: MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.3,
                child: Row(
                  children: [
                    for (final (index, destination) in destinations.indexed)
                      Expanded(
                        child: _Tab(
                          destination: destination,
                          selected: index == selectedIndex,
                          onTap: () => onSelected(index),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final GatgetDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.gatgetColors;
    final style = selected
        ? GatgetTextStyles.captionStrong.copyWith(color: c.text)
        : GatgetTextStyles.caption.copyWith(color: c.textMuted);
    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(GatgetRadii.medium),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 2,
              children: [
                DecoratedBox(
                  decoration: ShapeDecoration(
                    color: selected ? c.marker : Colors.transparent,
                    shape: const StadiumBorder(),
                  ),
                  child: SizedBox(
                    width: 58,
                    height: 30,
                    child: Icon(
                      selected ? destination.selectedIcon : destination.icon,
                      size: 22,
                      color: selected ? c.onMarker : c.textMuted,
                    ),
                  ),
                ),
                Text(
                  destination.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
