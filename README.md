# gatget_ui

Flutter components shared by the GATGET apps: one look, no product logic, no network access.

## Use

```yaml
dependencies:
  material_ui: ^1.14.0
  gatget_ui:
    git:
      url: https://github.com/GATGET-Security/gatget-ui.git
      ref: <full commit of the release tag>
```

Commit `pubspec.lock` in the app and set `uses-material-design: true` under `flutter:`, because the
components draw arrows and check marks with Material Icons.

```dart
import 'package:gatget_ui/gatget_ui.dart';
import 'package:material_ui/material_ui.dart';

MaterialApp(theme: GatgetTheme.light, darkTheme: GatgetTheme.dark, home: …);
```

Import `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`. Flutter has
deprecated the latter, and its `Theme` and `MaterialApp` are different classes: the components would
not find the theme.

## Contents

| | |
|---|---|
| Tokens | `GatgetColors` (`context.gatgetColors`), `GatgetTextStyles`, `GatgetSpacing`, `GatgetRadii`, `GatgetLayout` |
| Theme | `GatgetTheme.light`, `GatgetTheme.dark` |
| Actions | `GatgetButton`, `GatgetIconButton`, `GatgetButtonRow`, `showGatgetConfirm` |
| Status | `GatgetBadge` with `GatgetTone`, `GatgetNotice`, `GatgetEmpty` |
| Lists | `GatgetSection`, `GatgetPanel`, `GatgetRowGroup`, `GatgetListRow`, `GatgetSwitchRow` |
| Forms | `GatgetField`, `GatgetChips` |
| Pages | `GatgetPage`, `GatgetPageTitle`, `GatgetNavigationBar` |

- All texts come from the app, the package contains none.
- Long lists: `GatgetPage.slivers` with `GatgetSliverRowGroup` builds only the visible rows.
- Yellow (`marker`) means "here" or "running", never success or a button.
- A screen has at most one primary button.

## Example

```sh
cd example
flutter create --platforms=web,android .
flutter run
```

## Development

Flutter 3.50.4. Before a pull request: `dart format .`, `flutter analyze`, `flutter test`.
Versions follow semantic versioning; a published tag is never moved.

Apache-2.0. The bundled IBM Plex fonts are under the SIL Open Font License, see `NOTICE`.
