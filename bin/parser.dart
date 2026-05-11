import 'dart:io';
import 'package:macroparser/parser.dart';

void main(List<String> args) {
  // Pass a path to an Excel file as an argument:
  //   dart run bin/test_parser.dart path/to/file.xlsx
  if (args.isEmpty) {
    print('Usage: dart run bin/test_parser.dart <path-to-excel-file>');
    exit(1);
  }

  final file = File(args.first);
  if (!file.existsSync()) {
    print('File not found: ${file.path}');
    exit(1);
  }

  parseFile(file);
  // final parser = ExcelParser();
  // parser.parseFile(file);
}
