import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height:90,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            top: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
              child: Container(
                height: 75,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(60),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:0.1),
                      blurRadius: 20,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            right: 10,
            top: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(
                  index: 0,
                  iconPath: 'assets/icons/homeIcon.svg',
                  isSelected: selectedIndex == 0,
                ),
                _buildNavItem(
                  index: 1,
                  iconPath: 'assets/icons/searchIcon.svg',
                  isSelected: selectedIndex == 1,
                ),
                _buildNavItem(
                  index: 2,
                  iconPath: 'assets/icons/chatIcon.svg',
                  isSelected: selectedIndex == 2,
                ),
                _buildNavItem(
                  index: 3,
                  iconPath: 'assets/icons/heartIcon.svg',
                  isSelected: selectedIndex == 3,
                ),
                _buildNavItem(
                  index: 4,
                  iconPath: 'assets/icons/userIcon.svg',
                  isSelected: selectedIndex == 4,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String iconPath,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => onItemTapped(index),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF1E88E5) : Color(0xFF333333),
          shape: BoxShape.circle,
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: Color(0xFF1E88E5).withValues(alpha:0.3),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ]
              : [],
        ),
        child: Center(
          child: SvgPicture.asset(
            iconPath,
            width: 30,
            height: 30,
            colorFilter: ColorFilter.mode(
              Colors.white,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
