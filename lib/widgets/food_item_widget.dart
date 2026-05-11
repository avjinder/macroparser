import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:macroparser/model/food_item.dart';
import 'package:macroparser/utility/food_item_generator.dart';

class FoodItemWidget extends StatelessWidget {
  final FoodItem foodItem;
  const FoodItemWidget(this.foodItem, {super.key});

  // TODO: Add icons
  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      color: Colors.grey.shade800,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Text(
            foodItem.name,
            style: Theme.of(context).textTheme.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

@Preview(name: "FoodItem")
Widget foodItemPreview() {
  final foodItem = generateFoodItem();
  return SizedBox(height: 100, width: 120, child: FoodItemWidget(foodItem));
}
