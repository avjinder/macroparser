import 'dart:math';

import 'package:macroparser/model/food_item.dart';
import 'package:macroparser/model/food_log.dart';

final _random = Random();
final _foods = <String>[
  "Ice Cream",
  "Milk",
  "Eggs",
  "Peanuts",
  "Cereal",
  "Mango",
  "Banana",
  "Celery",
  "Chicken",
  "Fish",
];

double _randDouble({double max = 10}) => _random.nextDouble() * max;
int _randInt({int max = 100}) => _random.nextInt(max);

FoodItem generateFoodItem({String name = "Random Snack"}) => FoodItem(
  name: _foods.random(),
  servingSize: "1 cup",
  servingQuantity: "100ml",
  servingWeight: "100g",
  calories: _randDouble(max: 100),
  nutrition: FoodItemNutrition(
    fat: _randDouble(),
    carbohydrate: _randDouble(),
    protein: _randDouble(),
    saturatedFat: _randDouble(),
    sodium: _randDouble(),
    fiber: _randDouble(),
    sugar: _randDouble(),
    iron: _randDouble(),
    calcium: _randDouble(),
    potassium: _randDouble(),
  ),
);

FoodLog generateFoodLog(int count) {
  final foodLog = FoodLog.empty();
  for (var i = 0; i < count; i++) {
    final item = generateFoodItem();
    foodLog.add(FoodLogItem(date: DateTime.now(), foodItem: item));
  }
  return foodLog;
}

extension ListRandomExtension<T> on List<T> {
  T random() {
    if (isEmpty)
      throw StateError('Cannot get a random element from an empty list');
    final index = _random.nextInt(length);
    return this[index];
  }
}
