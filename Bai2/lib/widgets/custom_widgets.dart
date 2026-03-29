import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  // Dùng chung
  final String label;
  final String? hint;

  // Cho TextFormField
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final Widget? suffixIcon;

  // Cho DropdownFormField
  final String? dropdownValue;
  final List<String>? dropdownItems;
  final void Function(String?)? onChanged;

  const CustomFormField({
    super.key,
    required this.label,
    this.hint,
    // Text
    this.controller,
    this.validator,
    this.obscureText = false,
    this.suffixIcon,
    // Dropdown
    this.dropdownValue,
    this.dropdownItems,
    this.onChanged,
  });

  // Border dùng chung
  OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  InputDecoration get _decoration => InputDecoration(
    labelText: label,
    hintText: hint,
    suffixIcon: suffixIcon,
    enabledBorder:      _border(Colors.grey),
    focusedBorder:      _border(Colors.orange, width: 2),
    errorBorder:        _border(Colors.red,    width: 2),
    focusedErrorBorder: _border(Colors.red,    width: 2),
  );

  @override
  Widget build(BuildContext context) {
    // Nếu có dropdownItems → render Dropdown, ngược lại → render TextField
    if (dropdownItems != null) {
      return DropdownButtonFormField<String>(
        value: dropdownValue,
        decoration: _decoration,
        items: dropdownItems!
            .map((item) => DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
      );
    }

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      decoration: _decoration,
    );
  }
}