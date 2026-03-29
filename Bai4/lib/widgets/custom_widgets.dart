import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final String label;
  final String? dropdownValue;
  final List<String>? dropdownItems;
  final void Function(String?)? onChanged;

  const CustomFormField({
    super.key,
    required this.label,
    this.dropdownValue,
    this.dropdownItems,
    this.onChanged,
  });

  OutlineInputBorder _border(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: dropdownValue,
      decoration: InputDecoration(
        labelText: label.isEmpty ? null : label,
        enabledBorder:      _border(Colors.grey),
        focusedBorder:      _border(Colors.orange, width: 2),
        errorBorder:        _border(Colors.red,    width: 2),
        focusedErrorBorder: _border(Colors.red,    width: 2),
      ),
      items: dropdownItems
          ?.map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: onChanged,
    );
  }
}