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
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredItems = widget.foodLog.foodLogItems.where((item) {
      final name = item.foodItem.name.toLowerCase();
      final query = _searchQuery.toLowerCase();
      return name.contains(query);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 24.0),
          child: SearchBar(
            hintText: 'Search foods...',
            leading: const Icon(Icons.search),
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.all(64),
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200,
              mainAxisSpacing: 20,
              crossAxisSpacing: 40,
            ),
            // itemCount: widget.foodLog.foodLogItems.length,
            itemCount: filteredItems.length,
            itemBuilder: (context, index) {
              // final item = widget.foodLog.foodLogItems[index];
              final item = filteredItems[index];
              return FoodItemWidget(item.foodItem);
            },
          ),
        ),
      ],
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
