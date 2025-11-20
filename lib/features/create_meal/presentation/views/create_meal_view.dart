import 'package:flutter/material.dart';

import 'widgets/create_meal_view_body.dart';
import 'widgets/custom_drawer.dart';

class CreateMealView extends StatelessWidget {
  const CreateMealView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(drawer: CustomDrawer(), body: CreateMealViewBody());
  }
}
