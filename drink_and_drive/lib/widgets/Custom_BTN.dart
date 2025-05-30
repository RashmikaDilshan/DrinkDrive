import 'package:flutter/material.dart';

//custom Button widget
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.btnName,
    required this.btnColor,
    required this.onPressed,
    this.fontSize = 16,
  });

  final String btnName;
  final Color btnColor;
  final double fontSize;

  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(350, 50),
        backgroundColor: btnColor,
        alignment: Alignment.center,
      ),
      child: Text(
        btnName,
        semanticsLabel: btnName,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
