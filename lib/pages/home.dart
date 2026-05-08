import 'dart:io';

import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter/material.dart';
import 'package:macroparser/model/food_log.dart';
import 'package:macroparser/parser.dart';
import 'package:macroparser/views/empty_data_view.dart';
import 'package:macroparser/views/food_log_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FoodLog? foodLog;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DropTarget(
        onDragDone: (details) {
          final files = details.files;
          if (files.isNotEmpty) {
            final filepath = files.first.path;
            final file = File(filepath);
            final parser = ExcelParser();
            setState(() {
              foodLog = parser.parseFile(file);
            });
          }
        },
        child: foodLog == null ? EmptyDataView() : FoodLogView(foodLog!),
      ),
      // body: foodLog == null ? EmptyDataView() : FoodLogView(foodLog!),
    );
  }
}

