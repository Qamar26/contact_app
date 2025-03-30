import 'package:flutter/material.dart';

typedef CustomInputFieldCallback = String? Function(String value);

class CustomInputField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final TextInputType textInputType;
  final CustomInputFieldCallback validator;

  const CustomInputField({
    required this.hintText,
    required this.controller,
    required this.validator,
    required this.textInputType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: textInputType,
      style: const TextStyle(color: Color(0xffFFF1D4)),
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) => validator(value!),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xffFFF1D4)),
        border: _buildBorder(const Color(0xffFFF1D4)),
        focusedBorder: _buildBorder(const Color(0xffFFF1D4)),
        disabledBorder: _buildBorder(const Color(0xffFFF1D4)),
        enabledBorder: _buildBorder(const Color(0xffFFF1D4)),
        errorBorder: _buildBorder(Colors.red),
        focusedErrorBorder: _buildBorder(Colors.red),
      ),
    );
  }

  OutlineInputBorder _buildBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color),
    );
  }
}