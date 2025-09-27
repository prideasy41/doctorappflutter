import 'package:eazydoctor/utils/theme_extensions.dart';
import 'package:flutter/material.dart';

class EntryField extends StatelessWidget {
  final String? hintText;
  final String? initialValue;
  final TextEditingController? controller;
  final String? label;
  final Color? fillColor;
  final int? maxLines;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool readOnly;
  final Function()? onTap;

  const EntryField({
    super.key,
    this.hintText,
    this.initialValue,
    this.controller,
    this.label,
    this.fillColor,
    this.maxLines,
    this.prefixIcon,
    this.suffixIcon,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label?.isNotEmpty ?? false)
          Text(
            label ?? '',
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        if (label?.isNotEmpty ?? false) const SizedBox(height: 15),
        TextFormField(
          onTap: onTap,
          readOnly: readOnly,
          maxLines: maxLines,
          initialValue: initialValue,
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: prefixIcon != null
                ? Icon(
                    prefixIcon,
                    color: context.primaryColor,
                  )
                : null,
            suffixIcon: suffixIcon,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 19,
            ),
            hintText: hintText,
            hintStyle: const TextStyle(fontSize: 14),
            filled: true,
            fillColor: fillColor ?? context.backgroundColor,
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: theme.dividerColor,
                width: 0.5,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: theme.dividerColor,
                width: 0.5,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: theme.dividerColor,
                width: 0.5,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}
