import 'package:flutter/material.dart';

import '../core/theme/app_strings.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        selectedIconTheme: const IconThemeData(size: 22),
        unselectedIconTheme: const IconThemeData(size: 22),

        onTap: onTap,
        items: [
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(vertical: 3, horizontal: 15),
              margin: EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color:
                    isDarkMode == true && currentIndex == 0
                        ? Colors.grey.shade800
                        : isDarkMode == false && currentIndex == 0
                        ? Colors.grey.shade200
                        : Colors.transparent,
              ),

              child: Icon(Icons.cloud_outlined),
            ),
            label: AppStrings.weather,
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(vertical: 3, horizontal: 15),
              margin: EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color:
                    isDarkMode == true && currentIndex == 1
                        ? Colors.grey.shade800
                        : isDarkMode == false && currentIndex == 1
                        ? Colors.grey.shade200
                        : Colors.transparent,
              ),
              child: Icon(Icons.online_prediction),
            ),
            label: AppStrings.forecast,
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(vertical: 3, horizontal: 15),
              margin: EdgeInsets.symmetric(vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color:
                    isDarkMode == true && currentIndex == 2
                        ? Colors.grey.shade800
                        : isDarkMode == false && currentIndex == 2
                        ? Colors.grey.shade200
                        : Colors.transparent,
              ),
              child: Icon(Icons.map_outlined),
            ),
            label: AppStrings.maps,
          ),
        ],
      ),
    );
  }
}
