import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:macroparser/model/food_item.dart';
import 'package:macroparser/utility/food_item_generator.dart';

//TODO: Remove in not needed
class MacroHintWidget extends StatelessWidget {
  final FoodItemNutrition nutrition;
  const MacroHintWidget(this.nutrition, {super.key});

  @override
  Widget build(BuildContext context) {
    final total =
        nutrition.fat.value +
        nutrition.protein.value +
        nutrition.carbohydrate.value;
    final fatFlex = (nutrition.fat.value / total * 100).round();
    final carbFlex = (nutrition.carbohydrate.value / total * 100).round();
    final proteinFlex = (nutrition.protein.value / total * 100).round();
    print("Macros Total: $total, F: $fatFlex, C: $carbFlex, P: $proteinFlex");

    return Column(
      children: [
        Flexible(
          flex: fatFlex,
          child: Container(width: double.infinity, color: Colors.green),
        ),
        Flexible(
          flex: carbFlex,
          child: Container(color: Colors.blue, width: double.infinity),
        ),
        Flexible(
          flex: proteinFlex,
          child: Container(color: Colors.red, width: double.infinity),
        ),
      ],
    );
  }
}

@Preview(name: "Macros Hint")
Widget macrosHintWidget() {
  final foodItem = generateFoodItem();
  return MacroHintWidget(foodItem.nutrition);
}
