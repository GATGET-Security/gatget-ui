import 'package:material_ui/material_ui.dart';

import 'button.dart';

/// Asks before something that cannot be taken back easily. Dismissing the
/// dialog counts as "no".
Future<bool> showGatgetConfirm(
  BuildContext context, {
  required String title,
  required String confirmLabel,
  required String cancelLabel,
  String? message,
  bool destructive = false,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: message == null
          ? null
          : SingleChildScrollView(child: Text(message)),
      actions: [
        GatgetButton(
          label: cancelLabel,
          size: GatgetButtonSize.medium,
          variant: GatgetButtonVariant.ghost,
          onPressed: () => Navigator.pop(context, false),
        ),
        GatgetButton(
          label: confirmLabel,
          size: GatgetButtonSize.medium,
          variant: destructive
              ? GatgetButtonVariant.danger
              : GatgetButtonVariant.primary,
          onPressed: () => Navigator.pop(context, true),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
