import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final Function()? onTap;
  final num height;
  final TextStyle? style;
  final Widget? prefixIcon;
  final Color? color;

  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.height = 60,
    this.style,
    this.prefixIcon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MaterialButton(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      height: height.toDouble(),
      minWidth: double.infinity,
      onPressed: onTap,
      color: color ?? theme.primaryColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          prefixIcon ?? const SizedBox.shrink(),
          if (prefixIcon != null) const SizedBox(width: 15),
          Text(
            text,
            style: style ??
                theme.textTheme.titleSmall?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
          ),
        ],
      ),
    );
  }
}
