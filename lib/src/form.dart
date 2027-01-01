import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'theme.dart';
import 'tokens.dart';

/// Text field with its label above, so the label never disappears.
class GatgetField extends StatelessWidget {
  const GatgetField({
    required this.label,
    super.key,
    this.controller,
    this.focusNode,
    this.hint,
    this.error,
    this.technical = false,
    this.obscure = false,
    this.multiline = false,
    this.enabled = true,
    this.autofocus = false,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;
  final String? error;

  /// Addresses and tokens: monospace, no correction, no suggestions, no
  /// learning by the keyboard, no autofill.
  final bool technical;

  /// Hides the input. Only for single-line fields.
  final bool obscure;
  final bool multiline;
  final bool enabled;
  final bool autofocus;

  /// Longer input is cut off.
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final plain = technical || obscure;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        ExcludeSemantics(
          child: Text(label, style: GatgetTextStyles.smallStrong),
        ),
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            enabled: enabled,
            autofocus: autofocus,
            obscureText: obscure,
            autocorrect: !plain,
            enableSuggestions: !plain,
            enableIMEPersonalizedLearning: !plain,
            autofillHints: plain ? null : const <String>[],
            textCapitalization: plain
                ? TextCapitalization.none
                : TextCapitalization.sentences,
            minLines: multiline ? 5 : 1,
            maxLines: multiline ? 12 : 1,
            inputFormatters: [
              if (maxLength != null)
                LengthLimitingTextInputFormatter(maxLength),
            ],
            keyboardType:
                keyboardType ?? (multiline ? TextInputType.multiline : null),
            textInputAction: textInputAction,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            style: technical ? GatgetTextStyles.mono : GatgetTextStyles.body,
            decoration: InputDecoration(hintText: hint, errorText: error),
          ),
        ),
      ],
    );
  }
}

@immutable
class GatgetOption<T> {
  const GatgetOption(this.value, this.label);

  final T value;
  final String label;
}

/// Exactly one of a few short options.
class GatgetChips<T> extends StatelessWidget {
  const GatgetChips({
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
    this.label,
  });

  final String? label;
  final List<GatgetOption<T>> options;
  final T value;
  final ValueChanged<T>? onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.gatgetColors;
    final change = onChanged;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        if (label != null) Text(label!, style: GatgetTextStyles.smallStrong),
        Wrap(
          spacing: GatgetSpacing.small,
          children: [
            for (final option in options)
              MergeSemantics(
                child: Semantics(
                  checked: option.value == value,
                  inMutuallyExclusiveGroup: true,
                  child: TextButton(
                    onPressed: change == null
                        ? null
                        : () => change(option.value),
                    // 40 high, but `padded` keeps the touch target at 48.
                    style: TextButton.styleFrom(
                      minimumSize: const Size(0, 40),
                      tapTargetSize: MaterialTapTargetSize.padded,
                      visualDensity: VisualDensity.standard,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      shape: const StadiumBorder(),
                      textStyle: GatgetTextStyles.smallStrong,
                      backgroundColor: option.value == value ? c.ink : c.sunken,
                      foregroundColor: option.value == value ? c.onInk : c.text,
                      disabledBackgroundColor: c.sunken,
                      disabledForegroundColor: c.textMuted,
                    ),
                    child: Text(option.label),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
