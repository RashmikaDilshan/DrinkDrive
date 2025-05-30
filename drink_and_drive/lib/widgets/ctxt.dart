import 'package:flutter/material.dart';

// Custom Text widget
class CtmText extends StatelessWidget {
  const CtmText({
    super.key,
    required this.sampleTxt,
    required this.sampleTxtColor,
    this.fontSize = 48,
    this.fontWeight = FontWeight.normal,
    this.padding = const EdgeInsets.all(0),
    this.alignment = Alignment.centerLeft,
    this.backgroungColor = Colors.black,
  });

  final String sampleTxt;
  final Color sampleTxtColor;
  final double fontSize;
  final FontWeight fontWeight;
  final EdgeInsets padding;
  final Alignment alignment;
  final Color backgroungColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 700,
      alignment: alignment,
      padding: padding,
      decoration: BoxDecoration(color: backgroungColor),
      child: Text(
        sampleTxt,
        style: TextStyle(
          fontWeight: fontWeight,
          color: sampleTxtColor,
          fontSize: fontSize,
        ),
      ),
    );
  }
}
