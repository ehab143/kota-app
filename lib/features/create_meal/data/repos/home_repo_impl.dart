import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kota_app/core/errors/failure.dart';
import 'package:kota_app/core/utils/api_server.dart';
import 'package:kota_app/features/create_meal/data/models/meal_model.dart';
import 'package:kota_app/features/create_meal/data/repos/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiService apiService;
  HomeRepoImpl(this.apiService);
  @override
  Future<Either<Failure, List<MealModel>>> fetchMeals() async {
    try {
      var data = await apiService.get(
        url: 'https://www.themealdb.com/api/json/v1/1/search.php?s=NAME',
      );
      List<MealModel> meals = [];
      for (var meal in data['meals']) {
        try {
          meals.add(MealModel.fromJson(meal));
        } catch (e) {
          meals.add(MealModel.fromJson(meal));
        }
      }
      return Right(meals);
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}
