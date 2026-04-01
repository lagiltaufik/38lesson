import 'package:dz38/domain/meal_entity.dart';

abstract interface class MealsRepository {
  Future<List<MealEntity>> getMeals();
}
