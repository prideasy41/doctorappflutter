import 'dart:convert';

import 'package:eazydoctor/appquanty/Hints.dart';
import 'package:eazydoctor/appquanty/constantcolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../appquanty/VlaidationFile.dart';
import '../../../../../appquanty/constSize.dart';

class CustomDateFieldReciept extends StatelessWidget {
  final DateTime? selectedDate;
  final VoidCallback onTap;

  const CustomDateFieldReciept({
    super.key,
    required this.selectedDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color:Kdark),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today),
            const SizedBox(width: 8),
            Text(
              selectedDate != null
                  ? "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}"
                  : "Select Date",
              style: TextStyle(
                color: selectedDate != null ? Kdark :Ktext, fontSize: KfontLg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}