import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

import 'componentcolor.dart';

class SearchTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isDarkMode;
  final VoidCallback? onTap;

  const SearchTextField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.isDarkMode,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SizedBox(
        height: 50, // Using nb_utils height
        child: TextField(
          controller: controller,
          onTap: onTap,
          onChanged: (value) => controller.text = value,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search, color: KFarmergreen),
            hintText: hintText,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: KFarmergreen),
            ),
          ),
        ),
      ),
    ).paddingSymmetric(horizontal: 16);
  }
}
