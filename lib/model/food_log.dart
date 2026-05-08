import 'food_item.dart';

// FoodLogItem represents a single food log entry with date and food item
class FoodLogItem {
  final DateTime date;
  final FoodItem foodItem;

  FoodLogItem({required this.date, required this.foodItem});

  @override
  String toString() {
    return "Date: $date\nFoodItem: $foodItem";
  }
}

class FoodLog {
  final List<FoodLogItem> foodLogItems;

  FoodLog({required this.foodLogItems});
  FoodLog.empty() : foodLogItems = [];

  void add(FoodLogItem item) => foodLogItems.add(item);

  @override
  String toString() {
    return foodLogItems.map((f) => f.toString()).toString();
  }
}
