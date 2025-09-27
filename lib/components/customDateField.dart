
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../main.dart';
import 'componentcolor.dart';
import '../store/theme_store.g/theme_store.dart';

class CustomDateField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;

  const CustomDateField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.initialDate,
    this.firstDate,
    this.lastDate,
  });

  Future<void> _selectDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? now,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
    );

    if (picked != null) {
      controller.text = DateFormat('dd-MM-YYYY').format(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      onTap: () => _selectDate(context),
      decoration: inputDecoration(
        label,
        hintText: hintText,
        suffixIcon: const Icon(Icons.calendar_today, color: KFarmergreen),
      ),
    );
  }

  InputDecoration inputDecoration(
      String label, {
        String? hintText,
        Widget? suffixIcon,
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
              ? Kblackcolor
              : KFarmergreen,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: KFarmergreen, width: 2),
      ),
      suffixIcon: suffixIcon,
    );
  }
}
