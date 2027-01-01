import 'package:material_ui/material_ui.dart';

import 'badge.dart';
import 'theme.dart';
import 'tokens.dart';

/// A heading, an optional action next to it and the content below.
class GatgetSection extends StatelessWidget {
  const GatgetSection({
    required this.children,
    super.key,
    this.title,
    this.action,
  });

  final String? title;
  final Widget? action;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: GatgetSpacing.small,
    children: [
      if (title != null) GatgetSectionHeader(title!, action: action),
      ...children,
    ],
  );
}

class GatgetSectionHeader extends StatelessWidget {
  const GatgetSectionHeader(this.title, {super.key, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 28),
    child: Row(
      spacing: GatgetSpacing.small,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(title, style: GatgetTextStyles.heading),
          ),
        ),
        ?action,
      ],
    ),
  );
}

/// Card for free content.
class GatgetPanel extends StatelessWidget {
  const GatgetPanel({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Material(
    color: context.gatgetColors.surface,
    borderRadius: BorderRadius.circular(GatgetRadii.large),
    child: Padding(
      padding: const EdgeInsets.all(GatgetSpacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: children,
      ),
    ),
  );
}

/// A few rows on one surface, separated by hairlines. For long lists use
/// [GatgetSliverRowGroup].
class GatgetRowGroup extends StatelessWidget {
  const GatgetRowGroup({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final (index, child) in children.indexed)
        _GroupRow(
          key: child.key == null ? null : ValueKey(child.key),
          first: index == 0,
          last: index == children.length - 1,
          child: child,
        ),
    ],
  );
}

/// Like [GatgetRowGroup], but builds only the rows that are on the screen.
class GatgetSliverRowGroup extends StatelessWidget {
  const GatgetSliverRowGroup({
    required this.itemCount,
    required this.itemBuilder,
    super.key,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) => SliverList.builder(
    itemCount: itemCount,
    itemBuilder: (context, index) => _GroupRow(
      first: index == 0,
      last: index == itemCount - 1,
      child: itemBuilder(context, index),
    ),
  );
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({
    required this.first,
    required this.last,
    required this.child,
    super.key,
  });

  final bool first;
  final bool last;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.gatgetColors;
    const radius = Radius.circular(GatgetRadii.large);
    return Material(
      color: c.surface,
      borderRadius: BorderRadius.vertical(
        top: first ? radius : Radius.zero,
        bottom: last ? radius : Radius.zero,
      ),
      // Only the corners need a clip.
      clipBehavior: first || last ? Clip.antiAlias : Clip.none,
      child: first
          ? child
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Divider(height: 1, indent: 16, color: c.hairline),
                child,
              ],
            ),
    );
  }
}

/// How a row can be chosen.
enum GatgetRowSelection {
  /// Exactly one of several.
  radio,

  /// Any number of several.
  checkbox,
}

class GatgetListRow extends StatelessWidget {
  const GatgetListRow({
    required this.title,
    super.key,
    this.subtitle,
    this.value,
    this.icon,
    this.badge,
    this.trailingIcon = Icons.chevron_right,
    this.strong = true,
    this.onTap,
  }) : selection = null,
       selected = false;

  /// One option of a list.
  const GatgetListRow.selectable({
    required this.title,
    required this.selected,
    required GatgetRowSelection this.selection,
    required this.onTap,
    super.key,
    this.subtitle,
    this.value,
    this.icon,
    this.badge,
    this.strong = true,
  }) : trailingIcon = null;

  final String title;
  final String? subtitle;
  final String? value;
  final IconData? icon;

  /// With a subtitle it stands in the second line, so the title keeps its width.
  final GatgetBadge? badge;

  /// Says what a tap does when it does not open a page. Needs [onTap].
  final IconData? trailingIcon;
  final bool strong;
  final bool selected;
  final GatgetRowSelection? selection;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.gatgetColors;
    final muted = GatgetTextStyles.small.copyWith(color: c.textMuted);
    Widget row([double valueWidth = 0]) => ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          spacing: 12,
          children: [
            if (icon != null) Icon(icon, size: 22, color: c.text),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                spacing: 1,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: strong
                        ? GatgetTextStyles.bodyStrong
                        : GatgetTextStyles.body,
                  ),
                  if (subtitle != null)
                    badge == null
                        ? Text(
                            subtitle!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: muted,
                          )
                        : _BadgeLine(
                            badge: badge!,
                            text: Text(
                              subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: muted,
                            ),
                          ),
                ],
              ),
            ),
            if (value != null)
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: valueWidth),
                child: Text(value!, textAlign: TextAlign.end, style: muted),
              ),
            if (subtitle == null) ?badge,
            if (selection != null)
              Icon(
                switch ((selection!, selected)) {
                  (GatgetRowSelection.radio, true) =>
                    Icons.radio_button_checked,
                  (GatgetRowSelection.radio, false) =>
                    Icons.radio_button_unchecked,
                  (GatgetRowSelection.checkbox, true) => Icons.check_box,
                  (GatgetRowSelection.checkbox, false) =>
                    Icons.check_box_outline_blank,
                },
                size: 22,
                color: selected ? c.ink : c.outline,
              )
            else if (onTap != null && trailingIcon != null)
              Icon(trailingIcon, size: 20, color: c.textMuted),
          ],
        ),
      ),
    );
    final content = value == null
        ? row()
        // The value takes the width it needs, but never more than 40 %.
        : LayoutBuilder(
            builder: (context, constraints) => row(constraints.maxWidth * 0.4),
          );
    return MergeSemantics(
      child: Semantics(
        button: onTap != null && selection == null ? true : null,
        checked: selection == null ? null : selected,
        inMutuallyExclusiveGroup: selection == GatgetRowSelection.radio
            ? true
            : null,
        child: onTap == null ? content : InkWell(onTap: onTap, child: content),
      ),
    );
  }
}

/// On narrow rows the badge gets shorter, so the text next to it stays visible.
class _BadgeLine extends StatelessWidget {
  const _BadgeLine({required this.badge, required this.text});

  final Widget badge;
  final Widget text;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Row(
      spacing: GatgetSpacing.small,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: constraints.maxWidth * 0.6),
          child: badge,
        ),
        Flexible(child: text),
      ],
    ),
  );
}

/// A setting that is on or off. The whole row reacts.
class GatgetSwitchRow extends StatelessWidget {
  const GatgetSwitchRow({
    required this.title,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String title;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final change = onChanged;
    return MergeSemantics(
      child: Semantics(
        toggled: value,
        enabled: change != null,
        child: InkWell(
          onTap: change == null ? null : () => change(!value),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: Text(title, style: GatgetTextStyles.bodyStrong),
                  ),
                  ExcludeSemantics(
                    child: ExcludeFocus(
                      child: IgnorePointer(
                        child: Switch(value: value, onChanged: change),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
