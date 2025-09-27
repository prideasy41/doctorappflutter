import 'package:flutter/material.dart';
// import '../utils/colors.dart';
// import '../main.dart';

import 'package:flutter/material.dart';

import 'componentcolor.dart';

class CustomRadioField<T> extends StatelessWidget {
  final String label;
  final T groupValue;
  final T value;
  final ValueChanged<T?> onChanged;

  const CustomRadioField({
    super.key,
    required this.label,
    required this.groupValue,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: KFarmergreen),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Radio<T>(
            value: value,
            groupValue: groupValue,
            onChanged: onChanged,
            activeColor: KFarmergreen, // Replace with your primary color
          ),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
