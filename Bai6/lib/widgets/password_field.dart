import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final List<String> realtimeErrors; // shown below field while typing
  final String? submitError;         // shown when form submitted
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;

  const PasswordField({
    super.key,
    required this.hint,
    required this.controller,
    this.realtimeErrors = const [],
    this.submitError,
    this.onChanged,
    this.focusNode,
    this.nextFocusNode,
  });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final errorText = widget.submitError ??
        (widget.realtimeErrors.isNotEmpty ? widget.realtimeErrors.first : null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          obscureText: _obscure,
          onChanged: widget.onChanged,
          textInputAction: widget.nextFocusNode != null
              ? TextInputAction.next
              : TextInputAction.done,
          onSubmitted: (_) {
            if (widget.nextFocusNode != null) {
              FocusScope.of(context).requestFocus(widget.nextFocusNode);
            }
          },
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: TextStyle(color: Colors.grey.shade400),
            errorText: errorText,
            suffixIcon: IconButton(
              icon: Icon(
                _obscure ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
                size: 20,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: errorText != null ? Colors.red : Colors.grey,
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: errorText != null
                    ? Colors.red
                    : Theme.of(context).colorScheme.primary,
                width: 2,
              ),
            ),
            errorBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
          ),
        ),
        // Show remaining errors below the first one
        if (widget.realtimeErrors.length > 1)
          ...widget.realtimeErrors.skip(1).map(
                (e) => Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(e,
                  style:
                  const TextStyle(color: Colors.red, fontSize: 12)),
            ),
          ),
      ],
    );
  }
}