import 'package:flutter/material.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound_category.dart';

class CategoryTabs extends StatelessWidget {
  final List<SoundCategory> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;

  const CategoryTabs({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    // Add "All" to categories list for display if it's not there
    final displayCategories = [
      SoundCategory(
        id: 'all',
        name: 'All',
        isSelected: selectedCategory == 'All',
      ),
      ...categories.map(
        (c) => SoundCategory(
          id: c.id,
          name: c.name,
          isSelected: c.name == selectedCategory,
        ),
      ),
    ];

    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: displayCategories.length,
        itemBuilder: (context, index) {
          final category = displayCategories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () => onCategorySelected(category.name),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: category.isSelected
                      ? const Color(0xFF7CB342)
                      : const Color(0xFF1A1F3A),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  category.name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: category.isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
