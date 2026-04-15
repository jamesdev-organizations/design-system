import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../tokens/design_tokens.dart';

/// BIZ Design System — DSInput (Text Field)
///
/// ─────────────────────────────────────────
/// DESIGNER: Visual config in assets/design_tokens/components.json → "input"
///           Change colors, border styles, radius there.
///
/// DEV: Wire [controller], [onChanged], [onSubmitted], [validator].
///      Use [TextEditingController] to read/set value programmatically.
/// ─────────────────────────────────────────
///
/// Example:
///   DSInput(
///     label: 'Email',
///     hint: 'Enter your email',
///     controller: _emailController,        // <── DEV: your controller
///     onChanged: (v) => _validate(v),      // <── DEV: your action
///     validator: (v) => v!.isEmpty         // <── DEV: your validation
///         ? 'Required'
///         : null,
///   )
class DSInput extends StatelessWidget {
  const DSInput({
    super.key,
    this.label,
    this.hint,
    this.helper,
    this.controller,                        // DEV: provide TextEditingController
    this.focusNode,
    this.onChanged,                         // DEV ACTION SLOT
    this.onSubmitted,                       // DEV ACTION SLOT
    this.validator,                         // DEV ACTION SLOT
    this.keyboardType,
    this.textInputAction,
    this.obscureText    = false,
    this.readOnly       = false,
    this.enabled        = true,
    this.maxLines       = 1,
    this.minLines,
    this.maxLength,
    this.inputFormatters,
    this.leadingIcon,
    this.trailingIcon,
    this.onTrailingTap,                     // DEV ACTION SLOT
    this.autofocus      = false,
    this.autocorrect    = true,
    this.prefixText,
    this.suffixText,
  });

  final String?                    label;
  final String?                    hint;
  final String?                    helper;
  final TextEditingController?     controller;    // DEV
  final FocusNode?                 focusNode;
  final ValueChanged<String>?      onChanged;     // DEV ACTION SLOT
  final ValueChanged<String>?      onSubmitted;   // DEV ACTION SLOT
  final FormFieldValidator<String>?validator;     // DEV ACTION SLOT
  final TextInputType?             keyboardType;
  final TextInputAction?           textInputAction;
  final bool                       obscureText;
  final bool                       readOnly;
  final bool                       enabled;
  final int                        maxLines;
  final int?                       minLines;
  final int?                       maxLength;
  final List<TextInputFormatter>?  inputFormatters;
  final IconData?                  leadingIcon;
  final IconData?                  trailingIcon;
  final VoidCallback?              onTrailingTap;  // DEV ACTION SLOT
  final bool                       autofocus;
  final bool                       autocorrect;
  final String?                    prefixText;
  final String?                    suffixText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:      controller,
      focusNode:       focusNode,
      onChanged:       onChanged,
      onFieldSubmitted: onSubmitted,
      validator:       validator,
      keyboardType:    keyboardType,
      textInputAction: textInputAction,
      obscureText:     obscureText,
      readOnly:        readOnly,
      enabled:         enabled,
      maxLines:        obscureText ? 1 : maxLines,
      minLines:        minLines,
      maxLength:       maxLength,
      inputFormatters: inputFormatters,
      autofocus:       autofocus,
      autocorrect:     autocorrect,
      style:           DSTextStyle.bodyLarge.copyWith(
        color: enabled ? DSColors.textPrimary : DSColors.textDisabled,
      ),
      cursorColor: DSColors.brandPrimary,
      decoration: InputDecoration(
        labelText:  label,
        hintText:   hint,
        helperText: helper,
        helperMaxLines: 3,
        prefixText: prefixText,
        suffixText: suffixText,
        prefixIcon: leadingIcon != null
            ? Icon(leadingIcon, size: DSIconSize.sm, color: DSColors.neutral500)
            : null,
        suffixIcon: trailingIcon != null
            ? GestureDetector(
                onTap: onTrailingTap,
                child: Icon(trailingIcon, size: DSIconSize.sm, color: DSColors.neutral500),
              )
            : null,
        counterText: '', // hide character counter — helper handles this
      ),
    );
  }
}

/// Password input with built-in show/hide toggle
class DSPasswordInput extends StatefulWidget {
  const DSPasswordInput({
    super.key,
    this.label        = 'Password',
    this.hint         = 'Enter password',
    this.controller,                        // DEV
    this.focusNode,
    this.onChanged,                         // DEV ACTION SLOT
    this.onSubmitted,                       // DEV ACTION SLOT
    this.validator,                         // DEV ACTION SLOT
    this.textInputAction,
    this.helper,
  });

  final String                     label;
  final String                     hint;
  final TextEditingController?     controller;
  final FocusNode?                 focusNode;
  final ValueChanged<String>?      onChanged;
  final ValueChanged<String>?      onSubmitted;
  final FormFieldValidator<String>?validator;
  final TextInputAction?           textInputAction;
  final String?                    helper;

  @override
  State<DSPasswordInput> createState() => _DSPasswordInputState();
}

class _DSPasswordInputState extends State<DSPasswordInput> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return DSInput(
      label:           widget.label,
      hint:            widget.hint,
      helper:          widget.helper,
      controller:      widget.controller,
      focusNode:       widget.focusNode,
      onChanged:       widget.onChanged,
      onSubmitted:     widget.onSubmitted,
      validator:       widget.validator,
      textInputAction: widget.textInputAction,
      obscureText:     _obscure,
      leadingIcon:     Icons.lock_outline,
      trailingIcon:    _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
      onTrailingTap:   () => setState(() => _obscure = !_obscure),
    );
  }
}
