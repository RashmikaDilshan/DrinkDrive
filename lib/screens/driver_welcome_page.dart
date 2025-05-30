import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/Custom_TEXT.dart';

// Driver page after navigating from DRIVER button
class DriverPage extends StatelessWidget {
  const DriverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Welcome!"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color.fromRGBO(0, 0, 0, 1),
      body: GestureDetector(
        onTap: () {},
        child: const Center(
          child: CustomText(
            sampleTxt: "Welcome, Driver!",
            sampleTxtColor: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            alignment: Alignment.center,
          ),
        ),
      ),
    );
  }
}

class LandingPage {
  const LandingPage();
}
