import 'package:flutter/material.dart';

//Custom text widget
class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.sampleTxt,
    required this.sampleTxtColor,
    this.fontSize = 48,
    this.fontWeight = FontWeight.normal,
    this.padding = const EdgeInsets.all(0),
    this.alignment = Alignment.centerLeft,
    this.backgroundColor = Colors.black,
  });
  final String sampleTxt;
  final Color sampleTxtColor;
  final double fontSize;
  final FontWeight fontWeight;
  final EdgeInsets padding;
  final Alignment alignment;
  final Color backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 700,
      alignment: alignment,
      padding: padding,
      decoration: BoxDecoration(color: backgroundColor),
      child: Text(
        sampleTxt,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: sampleTxtColor,
          fontSize: fontSize,
        ),
      ),
    );
  }
}
