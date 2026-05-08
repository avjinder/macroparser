import 'package:flutter/material.dart';

class EmptyDataView extends StatelessWidget {
  const EmptyDataView({super.key});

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
              ElevatedButton(onPressed: () {}, child: Text("Select File")),
            ],
          ),
        ),
      ],
    );
  }
}
