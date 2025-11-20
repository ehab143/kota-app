import 'package:flutter/material.dart';
import 'package:kota_app/constant.dart';
import 'package:kota_app/features/create_meal/data/models/meal_model.dart';
import 'package:kota_app/features/create_meal/data/repos/home_repo_impl.dart';
import 'package:kota_app/core/di/service_locator.dart';
import 'package:kota_app/features/splash/presentation/views/widgets/custom_container_widget.dart';
import 'custom_list_view.dart';

import 'show_menu_souces.dart';

class CreateMealViewBody extends StatefulWidget {
  const CreateMealViewBody({super.key});

  @override
  State<CreateMealViewBody> createState() => _CreateMealViewBodyState();
}

class _CreateMealViewBodyState extends State<CreateMealViewBody> {
  List<MealModel> _meals = [];
  bool _loading = true;
  String? _error;
  MealModel? _selectedMeal;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    final repo = getIt<HomeRepoImpl>();
    final result = await repo.fetchMeals();
    result.fold(
      (failure) {
        setState(() {
          _error = failure.errMessage;
          _loading = false;
        });
      },
      (meals) {
        setState(() {
          _meals = meals;
          _loading = false;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 35),
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                icon: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: kPrimaryColor,
                  ),
                  child: Icon(Icons.menu, size: 60, color: Colors.black),
                ),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),

            Text(
              'Create your kota',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),

            // Meals horizontal list
            if (_loading)
              SizedBox(
                height: 110,
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_error != null)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(_error!, style: TextStyle(color: Colors.red)),
              )
            else
              CustomListView(
                meals: _meals,
                onItemSelected: (meal) {
                  setState(() {
                    _selectedMeal = meal;
                  });
                },
              ),

            SizedBox(height: 24),

            // Display the selected meal image, or fallback to a local asset
            if (_selectedMeal != null)
              SizedBox(
                height: 160,
                width: 180,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    _selectedMeal!.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                      color: Colors.grey[300],
                      child: Icon(Icons.image_not_supported),
                    ),
                  ),
                ),
              )
            else
              Image.asset(
                'assets/images/testImage.png',
                height: 160,
                width: 180,
                fit: BoxFit.contain,
              ),
            SizedBox(height: 24),
            SauceDrinkSelector(),
            SizedBox(height: 24),

            CustomContainerWidget(
              width: MediaQuery.of(context).size.width,
              height: 50,
              color: kPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
