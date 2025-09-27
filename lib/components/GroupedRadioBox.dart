import 'package:flutter/material.dart';
import 'componentcolor.dart';

class GroupedRadioBox<T> extends StatelessWidget {
  final String title;
  final List<T> options;
  final T selectedValue;
  final ValueChanged<T> onChanged;
  final Axis direction; // Axis.horizontal or Axis.vertical

  const GroupedRadioBox({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.onChanged,
    this.title = '',
    this.direction = Axis.vertical,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: KFarmergreen, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          Flex(
            direction: direction,
            children: options.map((option) {
              return InkWell(
                onTap: () => onChanged(option),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Radio<T>(
                      value: option,
                      groupValue: selectedValue,
                      onChanged: (val) => onChanged(val as T),
                    ),
                    Text(option.toString()),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
