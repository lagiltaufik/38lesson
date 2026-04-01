import 'package:dz38/domain/meal_entity.dart';
import 'package:dz38/domain/meals_repository.dart';

class GetMealUsecase {
  GetMealUsecase({required MealsRepository repository})
    : _repository = repository;
  MealsRepository _repository;
  Future<List<MealEntity>> getMeals() async {
    return await _repository.getMeals();
  }
}
