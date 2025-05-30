import 'package:flutter/material.dart';

class CtmButton extends StatelessWidget {
  const CtmButton({
    super.key,
    required this.btnName,
    required this.btnColor,
    required this.onTap,
    this.fontSize = 16,
  });

  final String btnName;
  final Color btnColor;
  final double fontSize;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(350, 50),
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
