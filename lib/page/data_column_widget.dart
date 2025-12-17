import 'package:flutter/material.dart';

class DataColumnWidget extends StatelessWidget {
  final int number;
  final bool isNumberSearch;

  const DataColumnWidget({super.key, required this.number,required this.isNumberSearch});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacer(),
        if(isNumberSearch)
          Container(color: Colors.red, height: number.toDouble(), width: 20),
        if(!isNumberSearch)
          Container(color: Colors.blue, height: number.toDouble(), width: 20),
        SizedBox(height: 5),
        Text(number.toString()),
      ],
    );
  }
}