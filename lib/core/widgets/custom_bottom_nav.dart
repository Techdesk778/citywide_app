import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBottomNav extends StatefulWidget {
  final Function(int) onItemSelected;
  final int initialIndex;

  const CustomBottomNav({
    super.key,
    required this.onItemSelected,
    this.initialIndex = 0,
  });

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    widget.onItemSelected(index);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(0, Icons.home_filled),
          _buildNavItem(1, Icons.credit_card),
          _buildNavItem(2, Icons.qr_code_scanner),
          _buildNavItem(3, Icons.notifications_none_rounded),
          _buildNavItem(4, Icons.person_outline_rounded),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon) {
    final bool isSelected = _selectedIndex == index;
    return Container(
      height: 55,
      width: 55,
      decoration: BoxDecoration(
        color: AppColors.richNavy,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: AppColors.accentBlue.withValues(alpha: 0.3),
                  blurRadius: 8,
                  spreadRadius: 1,
                )
              ]
            : null,
      ),
      child: InkWell(
        onTap: () => _onItemTapped(index),
        borderRadius: BorderRadius.circular(12),
        child: Icon(
          icon,
          color: isSelected ? AppColors.accentBlue : Colors.grey[300],
          size: 24,
        ),
      ),
    );
  }
}
