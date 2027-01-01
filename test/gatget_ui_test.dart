import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gatget_ui/gatget_ui.dart';

Widget app(Widget child, {ThemeData? theme, double textScale = 1}) =>
    MaterialApp(
      theme: theme ?? GatgetTheme.light,
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Scaffold(body: child),
        ),
      ),
    );

double contrast(Color a, Color b) {
  final x = a.computeLuminance();
  final y = b.computeLuminance();
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
}

void main() {
  for (final (name, c) in [
    ('light', GatgetColors.light),
    ('dark', GatgetColors.dark),
  ]) {
    test('$name: text reaches 4.5:1, borders and icons 3:1', () {
      final text = {
        'text/background': (c.text, c.background),
        'text/surface': (c.text, c.surface),
        'text/sunken': (c.text, c.sunken),
        'text/errorSoft': (c.text, c.errorSoft),
        'text/successSoft': (c.text, c.successSoft),
        'text/markerSoft': (c.text, c.markerSoft),
        'textMuted/background': (c.textMuted, c.background),
        'textMuted/surface': (c.textMuted, c.surface),
        'textMuted/sunken': (c.textMuted, c.sunken),
        'onInk/ink': (c.onInk, c.ink),
        'onMarker/marker': (c.onMarker, c.marker),
        'success/successSoft': (c.success, c.successSoft),
        'error/errorSoft': (c.error, c.errorSoft),
        'error/surface': (c.error, c.surface),
        'error/background': (c.error, c.background),
        'onError/error': (c.onError, c.error),
        'onSuccess/success': (c.onSuccess, c.success),
        'onTerminal/terminal': (c.onTerminal, c.terminal),
      };
      for (final MapEntry(:key, value: (a, b)) in text.entries) {
        expect(contrast(a, b), greaterThanOrEqualTo(4.5), reason: key);
      }
      expect(contrast(c.outline, c.surface), greaterThanOrEqualTo(3));
      expect(contrast(c.outline, c.background), greaterThanOrEqualTo(3));
    });
  }

  test('colours: lerp ends at both sides, copyWith changes one role', () {
    const light = GatgetColors.light;
    const dark = GatgetColors.dark;
    expect(light.lerp(dark, 0).text, light.text);
    expect(light.lerp(dark, 1).scrim, dark.scrim);
    expect(light.copyWith(marker: dark.ink).marker, dark.ink);
    expect(light.copyWith(marker: dark.ink).text, light.text);
  });

  testWidgets('button: taps, and without callback it is disabled', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      app(
        Column(
          children: [
            GatgetButton(label: 'Go', onPressed: () => taps++),
            const GatgetButton(label: 'Off', onPressed: null),
          ],
        ),
      ),
    );
    await tester.tap(find.text('Go'));
    await tester.tap(find.text('Off'));
    expect(taps, 1);
    expect(
      tester.getSemantics(find.text('Off')),
      isSemantics(label: 'Off', isButton: true, isEnabled: false),
    );
  });

  testWidgets('list row: one announcement with title, state and value', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        GatgetListRow(
          title: 'Title',
          subtitle: 'Below',
          value: 'Value',
          badge: const GatgetBadge('Done', tone: GatgetTone.success),
          onTap: () {},
        ),
      ),
    );
    final node = tester.getSemantics(find.byType(GatgetListRow));
    expect(node, isSemantics(isButton: true, hasTapAction: true));
    for (final part in ['Title', 'Below', 'Value', 'Done']) {
      expect(node.label, contains(part));
    }
  });

  testWidgets('list row without action is no button', (tester) async {
    await tester.pumpWidget(app(const GatgetListRow(title: 'Version')));
    expect(find.byIcon(Icons.chevron_right), findsNothing);
    expect(
      tester.getSemantics(find.byType(GatgetListRow)),
      isSemantics(isButton: false, hasTapAction: false),
    );
  });

  testWidgets('a short value stands at the right edge', (tester) async {
    await tester.pumpWidget(
      app(const GatgetListRow(title: 'Version', value: '1')),
    );
    expect(tester.getRect(find.text('1')).right, 800 - 16);
  });

  testWidgets('selectable rows, switches and chips announce their state', (
    tester,
  ) async {
    bool? switched;
    int? chosen;
    await tester.pumpWidget(
      app(
        Column(
          children: [
            GatgetRowGroup(
              children: [
                GatgetListRow.selectable(
                  title: 'One',
                  selected: true,
                  selection: GatgetRowSelection.radio,
                  onTap: () {},
                ),
                GatgetSwitchRow(
                  title: 'Auto',
                  value: false,
                  onChanged: (value) => switched = value,
                ),
              ],
            ),
            GatgetChips(
              value: 1,
              onChanged: (value) => chosen = value,
              options: const [GatgetOption(1, 'A'), GatgetOption(2, 'B')],
            ),
          ],
        ),
      ),
    );
    expect(
      tester.getSemantics(find.text('One')),
      isSemantics(
        label: 'One',
        hasCheckedState: true,
        isChecked: true,
        isInMutuallyExclusiveGroup: true,
      ),
    );
    expect(
      tester.getSemantics(find.text('Auto')),
      isSemantics(label: 'Auto', hasToggledState: true, isToggled: false),
    );
    expect(
      tester.getSemantics(find.text('B')),
      isSemantics(label: 'B', hasCheckedState: true, isChecked: false),
    );
    await tester.tap(find.byType(Switch), warnIfMissed: false);
    await tester.tap(find.text('B'));
    expect(switched, isTrue);
    expect(chosen, 2);
  });

  testWidgets('field: label names the input, secrets stay out of the IME', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        const GatgetField(
          label: 'Token',
          obscure: true,
          technical: true,
          maxLength: 4,
          error: 'Wrong',
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(EditableText)),
      isSemantics(label: 'Token', isTextField: true, isObscured: true),
    );
    await tester.enterText(find.byType(TextField), '123456');
    final input = tester.widget<EditableText>(find.byType(EditableText));
    expect(input.controller.text, '1234');
    expect(input.autocorrect, isFalse);
    expect(input.enableSuggestions, isFalse);
    expect(input.enableIMEPersonalizedLearning, isFalse);
    expect(input.autofillHints, isNull);
    expect(find.text('Wrong'), findsOneWidget);
  });

  testWidgets('expanded, count and selectable text', (tester) async {
    await tester.pumpWidget(
      app(
        Column(
          children: [
            GatgetButton(label: 'More', expanded: true, onPressed: () {}),
            GatgetIconButton(
              icon: Icons.inbox,
              label: 'Inbox, 120 unread',
              count: 120,
              onPressed: () {},
            ),
            const GatgetNotice('Copy me', selectable: true),
            const SelectionArea(child: GatgetNotice('Inner', selectable: true)),
            const GatgetField(label: 'Name', autofocus: true),
          ],
        ),
      ),
    );
    await tester.pump();
    expect(
      tester.getSemantics(find.text('More')),
      isSemantics(
        label: 'More',
        isButton: true,
        hasExpandedState: true,
        isExpanded: true,
      ),
    );
    expect(find.text('99+'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('99')), findsNothing);
    expect(find.byType(SelectionArea), findsNWidgets(2));
    final input = tester.widget<EditableText>(find.byType(EditableText));
    expect(input.focusNode.hasFocus, isTrue);
  });

  testWidgets('slivers keep the requested distance', (tester) async {
    await tester.pumpWidget(
      app(
        const GatgetPage.slivers(
          spacing: 16,
          slivers: [
            SliverToBoxAdapter(child: SizedBox(key: Key('a'), height: 10)),
            SliverToBoxAdapter(child: SizedBox(key: Key('b'), height: 10)),
          ],
        ),
      ),
    );
    final a = tester.getRect(find.byKey(const Key('a')));
    expect(tester.getRect(find.byKey(const Key('b'))).top - a.bottom, 16);
  });

  testWidgets('confirm: yes, no and dismissed', (tester) async {
    bool? answer;
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) => GatgetButton(
            label: 'Ask',
            onPressed: () async => answer = await showGatgetConfirm(
              context,
              title: 'Sure?',
              confirmLabel: 'Yes',
              cancelLabel: 'No',
            ),
          ),
        ),
      ),
    );
    Future<bool?> ask(Future<void> Function() react) async {
      answer = null;
      await tester.tap(find.text('Ask'));
      await tester.pumpAndSettle();
      await react();
      await tester.pumpAndSettle();
      return answer;
    }

    expect(await ask(() => tester.tap(find.text('Yes'))), isTrue);
    expect(await ask(() => tester.tap(find.text('No'))), isFalse);
    expect(await ask(() => tester.tapAt(const Offset(5, 5))), isFalse);
  });

  testWidgets('navigation bar: marks the area and reports taps', (
    tester,
  ) async {
    int? tapped;
    await tester.pumpWidget(
      app(
        GatgetNavigationBar(
          selectedIndex: 0,
          onSelected: (index) => tapped = index,
          destinations: const [
            GatgetDestination(
              label: 'Home',
              icon: Icons.home_outlined,
              selectedIcon: Icons.home,
            ),
            GatgetDestination(
              label: 'List',
              icon: Icons.list,
              selectedIcon: Icons.list,
            ),
          ],
        ),
      ),
    );
    expect(
      tester.getSemantics(find.text('Home')),
      isSemantics(label: 'Home', isSelected: true, isButton: true),
    );
    await tester.tap(find.text('List'));
    expect(tapped, 1);
  });

  testWidgets('long lists build only what is visible', (tester) async {
    var built = 0;
    await tester.pumpWidget(
      app(
        GatgetPage.slivers(
          slivers: [
            GatgetSliverRowGroup(
              itemCount: 5000,
              itemBuilder: (context, index) {
                built++;
                return GatgetListRow(title: 'Row $index');
              },
            ),
          ],
        ),
      ),
    );
    expect(built, lessThan(40));
  });

  testWidgets('page keeps the reading width on wide windows', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      app(GatgetPage(children: const [GatgetNotice('x', key: Key('notice'))])),
    );
    final box = tester.getRect(find.byKey(const Key('notice')));
    expect(box.width, GatgetLayout.contentMaxWidth);
    expect(box.center.dx, 700);
  });

  for (final (name, theme) in [
    ('light', GatgetTheme.light),
    ('dark', GatgetTheme.dark),
  ]) {
    testWidgets('$name: 320 dp with double text size, no overflow, targets', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(const Size(320, 1600));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        app(
          theme: theme,
          textScale: 2,
          GatgetPage(
            children: [
              GatgetPageTitle(
                'A rather long page title',
                actions: [
                  GatgetIconButton(
                    icon: Icons.settings,
                    label: 'Settings',
                    onPressed: () {},
                  ),
                ],
              ),
              GatgetButton(
                label: 'A label that needs more than one line here',
                icon: Icons.add,
                iconAfter: Icons.arrow_forward,
                onPressed: () {},
              ),
              GatgetRowGroup(
                children: [
                  GatgetListRow(
                    title: 'A title that is longer than the row is wide',
                    subtitle: 'Something below that is long as well',
                    value: 'long value',
                    icon: Icons.folder,
                    badge: const GatgetBadge('A very long status label'),
                    onTap: () {},
                  ),
                  GatgetListRow(
                    title: 'Title',
                    badge: const GatgetBadge('A very long status label'),
                    onTap: () {},
                  ),
                ],
              ),
              GatgetChips(
                value: 0,
                label: 'Choice',
                onChanged: (_) {},
                options: const [
                  GatgetOption(0, 'System'),
                  GatgetOption(1, 'Light'),
                  GatgetOption(2, 'Dark'),
                ],
              ),
            ],
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });
  }
}
