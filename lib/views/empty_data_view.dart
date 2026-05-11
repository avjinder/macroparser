import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class EmptyDataView extends StatelessWidget {
  final void Function(File? file) onFileSelected;
  const EmptyDataView({required this.onFileSelected, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.all(24),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white,
              width: 2.0,
              style: BorderStyle.solid,
            ),
          ),
        ),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Drop your Macrofactor exports here"),
              Text("OR"),
              ElevatedButton(
                onPressed: openFileSelector,
                child: Text("Select File"),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void openFileSelector() async {
    FilePickerResult? result = await FilePicker.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: ["xlsx"],
    );

    if (result != null && result.files.isNotEmpty) {
      final file = File(result.files.first.path!);
      onFileSelected(file);
    }
  }
}
