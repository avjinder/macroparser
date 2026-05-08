import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:macroparser/model/food_item.dart';

class FoodItemWidget extends StatelessWidget {
  final FoodItem foodItem;
  const FoodItemWidget(this.foodItem, {super.key});

  // TODO: Add icons
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(foodItem.name, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}

@Preview(name: "FoodItem")
Widget foodItemPreview() {
  final foodItem = FoodItem(
    name: "Queben 1% Milk",
    servingSize: "1 cup",
    servingQuantity: "100ml",
    servingWeight: "100ml",
    calories: 80.0,
    nutrition: FoodItemNutrition(
      fat: 10,
      carbohydrate: 20,
      protein: 10,
      saturatedFat: 10,
      sodium: 20,
      fiber: 10,
      sugar: 10,
      iron: 10,
      calcium: 10,
      potassium: 10,
    ),
  );
  return FoodItemWidget(foodItem);
}
