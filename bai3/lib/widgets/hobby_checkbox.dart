import 'package:flutter/material.dart';

// Widget checkbox tái sử dụng
class HobbyCheckbox extends StatelessWidget {
  final String hobby;
  final bool isSelected;
  final Function(bool?) onChanged;

  const HobbyCheckbox({
    super.key,
    required this.hobby,
    required this.isSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(hobby),
      value: isSelected,
      onChanged: onChanged,
    );
  }
}