import 'package:dartz/dartz.dart';
import 'package:kota_app/core/errors/failure.dart';
import 'package:kota_app/features/create_meal/data/models/meal_model.dart';

abstract class HomeRepo {
  Future<Either<Failure,List<MealModel>>> fetchMeals();
}