import 'package:flutter/material.dart';

class TextInputForm extends StatelessWidget {
  const TextInputForm({
    super.key,
    this.hintTxt = "n",
    this.fontSize = 18,
    this.fontWeight = FontWeight.bold,
    this.controller,
    this.validator,
    this.obscureText = false,
  });

  final String hintTxt;
  final double fontSize;
  final FontWeight fontWeight;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 15, right: 15),
      height: 50,
      width: 380,
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: obscureText,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(70),
            gapPadding: 4,
          ),
          hintText: hintTxt,
          hintStyle: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
        ),
      ),
    );
  }
}
