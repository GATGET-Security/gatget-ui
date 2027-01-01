import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'theme.dart';
import 'tokens.dart';

/// Scrolling body of a [Scaffold]: margins, reading width, safe areas and
/// pull to refresh.
class GatgetPage extends StatelessWidget {
  /// For pages with a manageable amount of content.
  GatgetPage({
    required List<Widget> children,
    super.key,
    this.onRefresh,
    this.controller,
  }) : slivers = [
         SliverToBoxAdapter(
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             spacing: GatgetSpacing.medium,
             children: children,
           ),
         ),
       ],
       spacing = 0;

  /// For long lists, together with [GatgetSliverRowGroup].
  const GatgetPage.slivers({
    required this.slivers,
    super.key,
    this.spacing = 0,
    this.onRefresh,
    this.controller,
  });

  final List<Widget> slivers;

  /// Gap between the slivers.
  final double spacing;

  /// The indicator stays until the future completes.
  final RefreshCallback? onRefresh;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.paddingOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = math.max(
          GatgetLayout.screenMargin,
          (constraints.maxWidth - GatgetLayout.contentMaxWidth) / 2,
        );
        final view = CustomScrollView(
          controller: controller,
          physics: onRefresh == null
              ? null
              : const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                math.max(side, insets.left),
                insets.top > 0 ? insets.top : 4,
                math.max(side, insets.right),
                28 + insets.bottom,
              ),
              sliver: SliverMainAxisGroup(
                slivers: [
                  for (final (index, sliver) in slivers.indexed) ...[
                    if (index > 0 && spacing > 0)
                      SliverToBoxAdapter(child: SizedBox(height: spacing)),
                    sliver,
                  ],
                ],
              ),
            ),
          ],
        );
        final refresh = onRefresh;
        return refresh == null
            ? view
            : RefreshIndicator(
                onRefresh: refresh,
                edgeOffset: insets.top,
                color: context.gatgetColors.ink,
                child: view,
              );
      },
    );
  }
}

/// Large title of a main area. Detail pages use an [AppBar] instead.
class GatgetPageTitle extends StatelessWidget {
  const GatgetPageTitle(this.title, {super.key, this.actions = const []});

  final String title;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: GatgetLayout.headerHeight),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GatgetTextStyles.display,
            ),
          ),
        ),
        ...actions,
      ],
    ),
  );
}
