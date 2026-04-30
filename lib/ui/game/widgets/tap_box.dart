import 'package:flutter/material.dart';

class TapBox extends StatelessWidget {
  final String value;
  final int index;
  final void Function(int) onTap;
  final Color Function(String) cellColor;
  const TapBox({super.key, required this.value, required this.index, required this.onTap, required this.cellColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(index),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white24),
        ),
        child: Center(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 46,
              fontWeight: FontWeight.bold,
              color: cellColor(value),
            ),
          ),
        ),
      ),
    );
  }
}
