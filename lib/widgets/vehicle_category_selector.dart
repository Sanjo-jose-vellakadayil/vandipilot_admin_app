import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class VehicleCategory {
  final String title;
  final String subtitle;
  final IconData icon;

  const VehicleCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class VehicleCategorySelector extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const VehicleCategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  static const List<VehicleCategory> categories = [
    VehicleCategory(
      title: 'Hatchback',
      subtitle: 'Economy',
      icon: Icons.directions_car_filled,
    ),
    VehicleCategory(
      title: 'Sedan',
      subtitle: 'Up to 4 Pax',
      icon: Icons.directions_car,
    ),
    VehicleCategory(
      title: 'SUV',
      subtitle: 'Up to 7 Pax',
      icon: Icons.airport_shuttle,
    ),
    VehicleCategory(
      title: 'Luxury',
      subtitle: 'Premium',
      icon: Icons.diamond,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.5,
      children: categories.map((category) {
        final isSelected = selectedCategory == category.title;
        return GestureDetector(
          onTap: () => onCategorySelected(category.title),
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.transparent,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : [],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  category.icon,
                  color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
                  size: 24,
                ),
                const SizedBox(height: 4),
                Text(
                  category.title.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : AppColors.onSurface,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  category.subtitle,
                  style: TextStyle(
                    fontSize: 8,
                    color: isSelected ? Colors.white70 : AppColors.outline,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
