import 'package:flutter/material.dart';

class TransferButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final Color? textColor;
  final double? fontSize;
  final Color? color;
  final bool isSelected;

  const TransferButton({
    super.key,
    required this.onTap,
    required this.text,
    this.textColor,
    this.fontSize,
    this.color,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 60,
        decoration: BoxDecoration(
          color: isSelected ? color : color?.withValues(alpha: 0.0),
          border: isSelected 
              ? Border.all(color: Colors.white.withValues(alpha: 0.0), width: 2)
              : Border.all(color: color?.withValues(alpha: 0.0) ?? Colors.transparent),
          boxShadow: isSelected ? [
            BoxShadow(
              color: color?.withValues(alpha: 0.5) ?? Colors.transparent,
              blurRadius: 15,
              spreadRadius: 2,
            )
          ] : [],
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: fontSize ?? 14,
              color: isSelected ? Colors.white : textColor?.withValues(alpha: 0.7),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
