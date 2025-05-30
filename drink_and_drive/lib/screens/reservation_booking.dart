import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: DriveMateApp()));
}

class DriveMateApp extends StatelessWidget {
  const DriveMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ReservationScreen(),
    );
  }
}

class ReservationScreen extends StatelessWidget {
  const ReservationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Bar: Icon (Left) & Title (Right)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.local_taxi,
                    color: Colors.white, size: 30), // Taxi Icon
                Text(
                  "DriveMate",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 60),

            // Form Fields
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildDropdownField("Pickup Location"),
                    const SizedBox(height: 30),
                    buildDropdownField("Destination"),
                    const SizedBox(height: 50),

                    const Text(
                      "Pickup Information",
                      style: TextStyle(
                          color: Color.fromARGB(255, 244, 238, 238),
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 50),

                    buildTextField("Name"),
                    const SizedBox(height: 20),
                    buildTextField("Mobile Number"),
                    const SizedBox(height: 20),
                    buildTextField("Vehicle"),
                    const SizedBox(height: 20),

                    Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 18),
                      width: double.infinity,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey[800],
                      ),
                      child: TextFormField(
                        obscureText: true,
                        cursorColor: Colors.white,
                        decoration: InputDecoration(
                          hintText: "password",
                          hintStyle: TextStyle(
                              fontSize: 18.0,
                              color: const Color.fromARGB(255, 200, 200, 200)),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    // Rsieserve Button
                    SizedBox(
                      height: 30,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 255, 255, 255),
                          foregroundColor: Colors.black,
                          padding: EdgeInsets.symmetric(vertical: 15),
                          textStyle: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        onPressed: () {
                          // Placeholder for reservation action
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Reservation Submitted')),
                          );
                        },
                        child: const Text("Reserve Your Driver"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Dropdown Field Widget
  Widget buildDropdownField(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey[800], // Dark gray background
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonFormField<String>(
        value: null,
        dropdownColor: Colors.grey[900], // Dropdown background color
        decoration: InputDecoration(border: InputBorder.none),
        items: ["Location 1", "Location 2"].map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value, style: TextStyle(color: Colors.white)),
          );
        }).toList(),
        onChanged: (value) {},
        hint: Text(label, style: TextStyle(color: Colors.white70)),
      ),
    );
  }

  // Text Input Field Widget
  Widget buildTextField(String hintText) {
    return TextField(
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.grey[800], // Input field background color
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
