import 'dart:io';

import 'package:excel_community/excel_community.dart';
import 'package:intl/intl.dart';
import 'package:macroparser/model/food_item.dart';
import 'package:macroparser/model/food_log.dart';

final _dateFormat = DateFormat('yyyy-MM-dd h:mm a');

FoodLog? parseFile(File file) {
  final bytes = file.readAsBytesSync();
  final excel = Excel.decodeBytes(bytes);

  Sheet? foodLogSheet = excel.tables['Food Log'];
  if (foodLogSheet == null) {
    // TODO: Replace with logger
    print("No 'Food Log' sheet found");
    return null;
  }

  var headers = _parseHeaders(foodLogSheet.row(0));

  var foodLog = FoodLog.empty();
  var seenItems = <String>{};

  for (var i = 1; i < foodLogSheet.maxRows; i++) {
    final row = SheetRow(foodLogSheet.row(i), headers);
    final name = _getFoodItemName(row);
    if (!seenItems.add(name)) {
      continue;
    }
    var item = _getFoodLogItem(row);
    if (item != null) {
      foodLog.add(item);
    }
  }

  return foodLog;
}

/// Parses the first row of the excel sheet and maps
/// header names to their column index.
Map<String, int> _parseHeaders(List<Data?> headers) {
  final headersMap = <String, int>{};
  for (var i = 0; i < headers.length; i++) {
    final header = headers[i];
    if (header != null && header.value != null) {
      final name = header.value!.toString();
      if (name.isNotEmpty) {
        headersMap[name] = i;
      }
    }
  }
  return headersMap;
}

String _getFoodItemName(SheetRow row) {
  return row.getString(FoodHeader.foodName);
}

FoodLogItem? _getFoodLogItem(SheetRow row) {
  final name = row.getString(FoodHeader.foodName);
  //TODO: log skipped row
  if (name.isEmpty) return null;
  final foodItem = FoodItem(
    name: name,
    servingSize: row.getString(FoodHeader.servingSize),
    servingQuantity: row.getString(FoodHeader.servingQty),
    servingWeight: row.getString(FoodHeader.servingWeight),
    calories: row.getDouble(FoodHeader.calories),
    nutrition: FoodItemNutrition(
      fat: row.getDouble(FoodHeader.fat),
      carbohydrate: row.getDouble(FoodHeader.carbs),
      protein: row.getDouble(FoodHeader.protein),
      saturatedFat: row.getDouble(FoodHeader.saturatedFat),
      sodium: row.getDouble(FoodHeader.sodium),
      fiber: row.getDouble(FoodHeader.fiber),
      sugar: row.getDouble(FoodHeader.sugars),
      iron: row.getDouble(FoodHeader.iron),
      calcium: row.getDouble(FoodHeader.calcium),
      potassium: row.getDouble(FoodHeader.potassium),
    ),
  );

  final dateStr = row.getString(FoodHeader.date);
  final timeStr = row.getString(FoodHeader.time);
  final date = _dateFormat.tryParse("$dateStr $timeStr") ?? DateTime.now();

  return FoodLogItem(date: date, foodItem: foodItem);
}
// }

class SheetRow {
  final List<Data?> _cells;
  final Map<String, int> _headers;

  SheetRow(this._cells, this._headers);

  dynamic _rawValue(FoodHeader field) {
    final index = _headers[field.headerName];
    if (index == null || index >= _cells.length) return null;
    return _cells[index]?.value;
  }

  String getString(FoodHeader field) => _rawValue(field)?.toString() ?? '';

  double getDouble(FoodHeader field) {
    final raw = _rawValue(field);
    if (raw is DoubleCellValue) return raw.value;
    if (raw is IntCellValue) return raw.value.toDouble();
    if (raw is TextCellValue) {
      return double.tryParse(raw.value.text ?? '') ?? 0.0;
    }
    return 0.0;
  }
}
