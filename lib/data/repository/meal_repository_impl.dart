import 'package:dz38/data/mapper/meal_mapper.dart';
import 'package:dz38/data/source/api_service.dart';
import 'package:dz38/data/source/local_source.dart';
import 'package:dz38/domain/meal_entity.dart';
import 'package:dz38/domain/meals_repository.dart';

class MealRepositoryImpl implements MealsRepository {
  MealRepositoryImpl({required ApiService service, required LocalSource local})
    : _service = service,
      _local = local;

  final ApiService _service;
  final LocalSource _local;

  @override
  Future<List<MealEntity>> getMeals() async {
    final cashedData = await _local.getMeals();
    if (cashedData.isNotEmpty)
      return cashedData.map((e) => e.toEntity()).toList();
    final data = _updateFromServer();
    return data;

    // final data = await _service.getMeals();
    // return data.map((e) => e.toEntity()).toList();
  }

  Future<List<MealEntity>> _updateFromServer() async {
    final freshData = await _service.getMeals();
    await _local.SaveMeals(freshData);
    return freshData.map((e) => e.toEntity()).toList();
  }
}
