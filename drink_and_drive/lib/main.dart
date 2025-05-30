import 'package:drink_and_drive/screens/customer_dashboard.dart';
import 'package:drink_and_drive/screens/first_page.dart';
import 'package:drink_and_drive/screens/login_page.dart';
import 'package:drink_and_drive/screens/register_page.dart';
import 'package:flutter/material.dart';
import 'screens/reservation_booking.dart';

void main() async {
  runApp(
    MaterialApp(
      initialRoute: "/",
      routes: {
        '/': (context) => const FirstPage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        "/reservation_booking": (context) => DriveMateApp(),
        "/cutomer_dash": (context) => ErrPage()
      },
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'drivemate',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
      ),
      home: MyApp(),
    );
  }
}
