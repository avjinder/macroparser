// represent data for a single food item
class FoodItem {
  final String name;
  final String servingSize;
  final String servingQuantity;
  final String servingWeight;
  final double calories;
  final FoodItemNutrition nutrition;

  FoodItem({
    required this.name,
    required this.servingSize,
    required this.servingQuantity,
    required this.servingWeight,
    required this.calories,
    required this.nutrition,
  });
}

/// represent nutrition data for a single food item
class FoodItemNutrition {
  final Nutrient fat;
  final Nutrient carbohydrate;
  final Nutrient protein;
  final Nutrient saturatedFat;
  final Nutrient sodium;
  final Nutrient fiber;
  final Nutrient sugar;
  final Nutrient iron;
  final Nutrient calcium;
  final Nutrient potassium;

  FoodItemNutrition({
    required double fat,
    required double carbohydrate,
    required double protein,
    required double saturatedFat,
    required double sodium,
    required double fiber,
    required double sugar,
    required double iron,
    required double calcium,
    required double potassium,
  }) : fat = Nutrient(fat, NutrientUnit.g)
    , carbohydrate = Nutrient(carbohydrate, NutrientUnit.g)
    , protein = Nutrient(protein, NutrientUnit.g)
    , saturatedFat = Nutrient(saturatedFat, NutrientUnit.g)
    , sodium = Nutrient(sodium, NutrientUnit.mg)
    , fiber = Nutrient(fiber, NutrientUnit.g)
    , sugar = Nutrient(sugar, NutrientUnit.g)
    , iron = Nutrient(iron, NutrientUnit.mg)
    , calcium = Nutrient(calcium, NutrientUnit.mg)
    , potassium = Nutrient(potassium, NutrientUnit.mg);
}

class Nutrient {
  final double value;
  final NutrientUnit unit;

  Nutrient(this.value, this.unit);
}

enum NutrientUnit { g, mg, mcg, ml, l }
