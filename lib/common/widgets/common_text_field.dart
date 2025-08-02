import 'package:flutter/material.dart';

class CommonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool isNumber;
  final bool isOptional;
   final TextInputType? keyboardType;

  const CommonTextField({
    super.key,
    required this.controller,
    required this.label,
    this.isNumber = false,
    this.isOptional = false,
     this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: isOptional ? '$label (optional)' : label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}