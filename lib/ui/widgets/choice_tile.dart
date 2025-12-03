import 'package:flutter/material.dart';

class ChoiceTile extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onPressed;

  const ChoiceTile({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(text),
      tileColor: isSelected ? Colors.black : null,
      onTap: onPressed,
    );
  }
}
