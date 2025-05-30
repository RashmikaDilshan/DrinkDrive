import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';

// Passenger page after navigating from PASSENGER button
class PassengerPage extends StatelessWidget {
  const PassengerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Passenger "),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color.fromRGBO(0, 0, 0, 1),
      body: const Center(
        child: CtmText(
          sampleTxt: "Welcome, Passenger!",
          sampleTxtColor: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          alignment: Alignment.center,
        ),
      ),
    );
  }
}
