import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class QuickLinks extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const QuickLinks({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
        Container(
        height: 70,
        width: 70,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(icon, size: 30, color: Colors.black),
        ),
      ),
          SizedBox(height: 7,),
          Text(title,style: TextStyle(color: AppColors.textPrimary,fontWeight: FontWeight.bold),)
        ],
      ),
    );
  }
}
