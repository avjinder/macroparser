// FoodItem represents data for a single food item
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

  @override
  String toString() {
    return "$name, $servingSize, $servingQuantity, $servingWeight, $calories\n\tNutrition: $nutrition";
  }
}

// FoodItemNutrition represents extended nutrition data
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
  }) : fat = Nutrient(fat, NutrientUnit.g),
       carbohydrate = Nutrient(carbohydrate, NutrientUnit.g),
       protein = Nutrient(protein, NutrientUnit.g),
       saturatedFat = Nutrient(saturatedFat, NutrientUnit.g),
       sodium = Nutrient(sodium, NutrientUnit.mg),
       fiber = Nutrient(fiber, NutrientUnit.g),
       sugar = Nutrient(sugar, NutrientUnit.g),
       iron = Nutrient(iron, NutrientUnit.mg),
       calcium = Nutrient(calcium, NutrientUnit.mg),
       potassium = Nutrient(potassium, NutrientUnit.mg);

  @override
  String toString() {
    return "Fat: $fat, Carbs: $carbohydrate, Protein: $protein, Sat.Fat: $saturatedFat, Sodium: $sodium, Fiber: $fiber, Sugar: $sugar, Iron: $iron, Calcium: $calcium, Pot.: $potassium";
  }
}

class Nutrient {
  final double value;
  final NutrientUnit unit;

  Nutrient(this.value, this.unit);

  @override
  String toString() => "$value$unit";
}

enum NutrientUnit {
  g,
  mg,
  mcg,
  ml,
  l;

  @override
  String toString() => name;
}

enum FoodHeader {
  date('Date'),
  time('Time'),
  foodName('Food Name'),
  servingSize('Serving Size'),
  servingQty('Serving Qty'),
  servingWeight('Serving Weight (g)'),
  calories('Calories (kcal)'),
  fat('Fat (g)'),
  carbs('Carbs (g)'),
  protein('Protein (g)'),
  alcohol('Alcohol (g)'),
  b12('B12, Cobalamin (mcg)'),
  b1('B1, Thiamine (mg)'),
  b2('B2, Riboflavin (mg)'),
  b3('B3, Niacin (mg)'),
  b5('B5, Pantothenic Acid (mg)'),
  b6('B6, Pyridoxine (mg)'),
  caffeine('Caffeine (mg)'),
  calcium('Calcium (mg)'),
  cholesterol('Cholesterol (mg)'),
  choline('Choline (mg)'),
  copper('Copper (mg)'),
  cysteine('Cysteine (g)'),
  monounsaturatedFat('Monounsaturated Fat (g)'),
  polyunsaturatedFat('Polyunsaturated Fat (g)'),
  saturatedFat('Saturated Fat (g)'),
  transFat('Trans Fat (g)'),
  fiber('Fiber (g)'),
  folate('Folate (mcg)'),
  histidine('Histidine (g)'),
  iron('Iron (mg)'),
  isoleucine('Isoleucine (g)'),
  leucine('Leucine (g)'),
  lysine('Lysine (g)'),
  magnesium('Magnesium (mg)'),
  manganese('Manganese (mg)'),
  methionine('Methionine (g)'),
  omega3Ala('Omega-3 ALA (g)'),
  omega3Dha('Omega-3 DHA (g)'),
  omega3Epa('Omega-3 EPA (g)'),
  omega3('Omega-3 (g)'),
  omega6('Omega-6 (g)'),
  phenylalanine('Phenylalanine (g)'),
  phosphorus('Phosphorus (mg)'),
  potassium('Potassium (mg)'),
  selenium('Selenium (mcg)'),
  sodium('Sodium (mg)'),
  starch('Starch (g)'),
  sugars('Sugars (g)'),
  sugarsAdded('Sugars Added (g)'),
  threonine('Threonine (g)'),
  tryptophan('Tryptophan (g)'),
  tyrosine('Tyrosine (g)'),
  valine('Valine (g)'),
  vitaminA('Vitamin A (mcg)'),
  vitaminC('Vitamin C (mg)'),
  vitaminD('Vitamin D (mcg)'),
  vitaminE('Vitamin E (mg)'),
  vitaminK('Vitamin K (mcg)'),
  water('Water (g)'),
  zinc('Zinc (mg)');

  final String headerName;
  const FoodHeader(this.headerName);
}
