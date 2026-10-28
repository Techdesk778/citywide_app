import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color? textColor;
  final double? fontSize;

  const CustomTextButton({
    super.key,
    required this.text,
    required this.onTap,
    this.textColor,
    this.fontSize
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: fontSize
        ),
      ),
    );
  }
}
