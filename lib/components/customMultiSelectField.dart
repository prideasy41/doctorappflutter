import 'package:flutter/material.dart';
import '../main.dart';
import '../store/theme_store.g/theme_store.dart';
import 'componentcolor.dart';
// import '../utils/colors.dart';
// import '../main.dart';

class CustomMultiSelectField<T> extends StatelessWidget {
  final String label;
  final String hintText;
  final List<T> selectedValues;
  final List<T> allOptions;
  final String Function(T) labelBuilder;
  final ValueChanged<List<T>> onSelectionChanged;

  const CustomMultiSelectField({
    super.key,
    required this.label,
    required this.hintText,
    required this.selectedValues,
    required this.allOptions,
    required this.labelBuilder,
    required this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showMultiSelectDialog(context),
      child: InputDecorator(
        decoration: inputDecoration(label, hintText: hintText),
        child: Text(
          selectedValues.isEmpty
              ? hintText
              : selectedValues.map(labelBuilder).join(', '),
          style: const TextStyle(color: Colors.black, fontSize: 16),
        ),
      ),
    );
  }

  void _showMultiSelectDialog(BuildContext context) async {
    final List<T>? results = await showDialog<List<T>>(
      context: context,
      builder: (_) {
        final tempSelected = [...selectedValues];
        return AlertDialog(
          title: Text(label),
          content: SingleChildScrollView(
            child: ListBody(
              children: allOptions.map((option) {
                return CheckboxListTile(
                  value: tempSelected.contains(option),
                  title: Text(labelBuilder(option)),
                  onChanged: (selected) {
                    if (selected == true) {
                      tempSelected.add(option);
                    } else {
                      tempSelected.remove(option);
                    }
                    // Rebuild dialog
                    (context as Element).markNeedsBuild();
                  },
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, null),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, tempSelected),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    if (results != null) {
      onSelectionChanged(results);
    }
  }

  InputDecoration inputDecoration(String label, {String? hintText}) {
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
        borderSide: const BorderSide(color: KFarmercolor, width: 2),
      ),
    );
  }
}
