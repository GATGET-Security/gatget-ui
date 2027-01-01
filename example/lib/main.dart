import 'package:material_ui/material_ui.dart';
import 'package:gatget_ui/gatget_ui.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key, this.initialMode = ThemeMode.system});

  final ThemeMode initialMode;

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  late ThemeMode _mode = widget.initialMode;
  int _tab = 0;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: GatgetTheme.light,
    darkTheme: GatgetTheme.dark,
    themeMode: _mode,
    home: Scaffold(
      body: switch (_tab) {
        0 => const ComponentsPage(),
        1 => const LongListPage(),
        _ => SettingsPage(
          mode: _mode,
          onMode: (mode) => setState(() => _mode = mode),
        ),
      },
      bottomNavigationBar: GatgetNavigationBar(
        selectedIndex: _tab,
        onSelected: (index) => setState(() => _tab = index),
        destinations: const [
          GatgetDestination(
            label: 'Components',
            icon: Icons.grid_view_outlined,
            selectedIcon: Icons.grid_view_sharp,
          ),
          GatgetDestination(
            label: 'List',
            icon: Icons.folder_outlined,
            selectedIcon: Icons.folder,
          ),
          GatgetDestination(
            label: 'Settings',
            icon: Icons.settings_outlined,
            selectedIcon: Icons.settings,
          ),
        ],
      ),
    ),
  );
}

class ComponentsPage extends StatelessWidget {
  const ComponentsPage({super.key});

  @override
  Widget build(BuildContext context) => GatgetPage(
    onRefresh: () => Future<void>.delayed(const Duration(milliseconds: 500)),
    children: [
      GatgetPageTitle(
        'Example',
        actions: [
          GatgetIconButton(
            icon: Icons.notifications_outlined,
            label: 'Notifications',
            onPressed: () {},
          ),
        ],
      ),
      const GatgetNotice('Sample data only.'),
      GatgetButton(label: 'New entry', icon: Icons.add, onPressed: () {}),
      GatgetSection(
        title: 'Active',
        children: [
          GatgetRowGroup(
            children: [
              GatgetListRow(
                title: 'Water the plants',
                subtitle: '10:24 · Garden',
                badge: const GatgetBadge('Running', tone: GatgetTone.active),
                onTap: () {},
              ),
              GatgetListRow(
                title: 'Paint the fence',
                subtitle: '09:10 · Garden',
                badge: const GatgetBadge('Waiting'),
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
      GatgetSection(
        title: 'Recent',
        children: [
          GatgetRowGroup(
            children: [
              GatgetListRow(
                title: 'Repair the lamp',
                badge: const GatgetBadge('Failed', tone: GatgetTone.error),
                onTap: () {},
              ),
              GatgetListRow(
                title: 'Sort the books',
                badge: const GatgetBadge('Done', tone: GatgetTone.success),
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
      GatgetNotice(
        'No connection.',
        tone: GatgetTone.error,
        children: [
          GatgetButton(
            label: 'Try again',
            size: GatgetButtonSize.medium,
            variant: GatgetButtonVariant.secondary,
            onPressed: () {},
          ),
        ],
      ),
      GatgetPanel(
        children: [
          const GatgetField(label: 'Name', hint: 'Shown in the list'),
          const GatgetField(
            label: 'Address',
            technical: true,
            error: 'The address must start with https://.',
          ),
          GatgetButtonRow(
            children: [
              const GatgetButton(
                label: 'Save',
                size: GatgetButtonSize.medium,
                onPressed: null,
              ),
              GatgetButton(
                label: 'Delete',
                size: GatgetButtonSize.medium,
                variant: GatgetButtonVariant.danger,
                onPressed: () => showGatgetConfirm(
                  context,
                  title: 'Delete the entry?',
                  message: 'It cannot be restored.',
                  confirmLabel: 'Delete',
                  cancelLabel: 'Cancel',
                  destructive: true,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class LongListPage extends StatelessWidget {
  const LongListPage({super.key});

  @override
  Widget build(BuildContext context) => GatgetPage.slivers(
    slivers: [
      const SliverToBoxAdapter(child: GatgetPageTitle('List')),
      GatgetSliverRowGroup(
        itemCount: 1000,
        itemBuilder: (context, index) =>
            GatgetListRow(title: 'Entry ${index + 1}', onTap: () {}),
      ),
    ],
  );
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({required this.mode, required this.onMode, super.key});

  final ThemeMode mode;
  final ValueChanged<ThemeMode> onMode;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _refresh = true;
  int _choice = 0;

  @override
  Widget build(BuildContext context) => GatgetPage(
    children: [
      const GatgetPageTitle('Settings'),
      GatgetChips(
        label: 'Design',
        value: widget.mode,
        onChanged: widget.onMode,
        options: const [
          GatgetOption(ThemeMode.system, 'System'),
          GatgetOption(ThemeMode.light, 'Light'),
          GatgetOption(ThemeMode.dark, 'Dark'),
        ],
      ),
      GatgetRowGroup(
        children: [
          GatgetSwitchRow(
            title: 'Refresh automatically',
            value: _refresh,
            onChanged: (value) => setState(() => _refresh = value),
          ),
          const GatgetListRow(title: 'Version', value: '0.1.0'),
        ],
      ),
      GatgetRowGroup(
        children: [
          for (final (index, title) in const ['First', 'Second'].indexed)
            GatgetListRow.selectable(
              title: title,
              selection: GatgetRowSelection.radio,
              selected: _choice == index,
              onTap: () => setState(() => _choice = index),
            ),
        ],
      ),
    ],
  );
}
