import 'package:flutter/material.dart';

import '../main.dart';
import 'componentcolor.dart';
// import '../utils/colors.dart';
// import '../main.dart';


class CustomDropdownField<T> extends StatelessWidget {
  final String label;
  final String hintText;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.hintText,
    required this.items,
    required this.onChanged,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items,
      onChanged: onChanged,
      decoration: inputDecoration(label, hintText: hintText),
      icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
      style: const TextStyle(color: Colors.black, fontSize: 16),
    );
  }

  InputDecoration inputDecoration(
      String label, {
        String? hintText,
      }) {
    return InputDecoration(
      labelText: label,
      hintText: hintText,
      labelStyle: const TextStyle(color: KFarmergreen),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: KFarmergreen),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(
          color: store.isDarkMode
              ? const Color.fromARGB(255, 46, 46, 46)
              : KFarmergreen,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: KFarmergreen, width: 2),
      ),
    );
  }
}
