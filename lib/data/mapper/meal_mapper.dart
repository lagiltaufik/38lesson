import 'package:dz38/data/model/meal_model.dart';
import 'package:dz38/domain/meal_entity.dart';

extension MealMapper on MealModel {
  MealEntity toEntity() {
    return MealEntity(name: name, id: id, image: image, rating: rating);
  }
}
