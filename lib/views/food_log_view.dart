import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:macroparser/model/food_log.dart';
import 'package:macroparser/utility/food_item_generator.dart';
import 'package:macroparser/widgets/food_item_widget.dart';

class FoodLogView extends StatefulWidget {
  final FoodLog foodLog;
  const FoodLogView(this.foodLog, {super.key});

  @override
  State<FoodLogView> createState() => _FoodLogViewState();
}

class _FoodLogViewState extends State<FoodLogView> {
  @override
  Widget build(BuildContext context) {
    // var info = widget.foodLog.toString();
    return GridView.builder(
      itemCount: widget.foodLog.foodLogItems.length,
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
      ),
      itemBuilder: (context, index) {
        final item = widget.foodLog.foodLogItems[index];
        return FoodItemWidget(item.foodItem);
      },
    );
  }
}

@Preview(name: "FoodLogView")
Widget foodLogPreview() {
  final foodLog = generateFoodLog(10);
  // return FoodLogView(foodLog);
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.black,
    ),
    home: Scaffold(body: FoodLogView(foodLog)),
    // home: Scaffold(body: Text("Hello World")),
  );
}
