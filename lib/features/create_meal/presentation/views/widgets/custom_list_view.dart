import 'package:flutter/material.dart';
import 'package:kota_app/features/create_meal/data/models/meal_model.dart';

import 'custom_list_view_item.dart';

typedef ItemSelectionCallback = void Function(MealModel meal);

class CustomListView extends StatefulWidget {
  const CustomListView({super.key, this.onItemSelected, this.meals});
  final ItemSelectionCallback? onItemSelected;
  final List<MealModel>? meals;

  @override
  State<CustomListView> createState() => _CustomListViewState();
}

class _CustomListViewState extends State<CustomListView> {
  int? _selectedIndex;
  @override
  Widget build(BuildContext context) {
    final items = widget.meals ?? [];
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.isNotEmpty ? items.length : 3,
        itemBuilder: (context, index) {
          final bool isSelected = index == _selectedIndex;
          final MealModel? meal = items.isNotEmpty ? items[index] : null;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = index;
              });
              if (widget.onItemSelected != null && meal != null) {
                widget.onItemSelected!(meal);
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: CustomListViewItem(
                isSelected: isSelected,
                imagePath: meal?.imageUrl ?? 'assets/images/testImage.png',
                title: meal?.strMeal,
              ),
            ),
          );
        },
      ),
    );
  }
}
