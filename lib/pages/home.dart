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
          // final files = details.files;
          final validFiles = details.files.where(
            (file) => file.path.toLowerCase().endsWith('.xlsx'),
          );
          if (validFiles.isNotEmpty) {
            final filepath = validFiles.first.path;
            getFoodLog(File(filepath));
          } else {
            showIncorrectFiletypeMessage();
          }
        },
        child: foodLog == null
            ? EmptyDataView(onFileSelected: onFileSelected)
            : FoodLogView(foodLog!),
      ),
    );
  }

  void showIncorrectFiletypeMessage() {
    final snackbar = SnackBar(
      content: Text("Invalid file dropped. Please drop an .xlsx file."),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }

  void onFileSelected(File? file) {
    if (file != null) {
      getFoodLog(file);
    }
  }

  void getFoodLog(File file) {
    setState(() {
      foodLog = parseFile(file);
    });
  }
}
