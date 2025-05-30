import 'package:drink_and_drive/screens/completed_jobs_page.dart';
import 'package:drink_and_drive/screens/driver_dashboard.dart';
import 'package:drink_and_drive/screens/job_page.dart';
import 'package:drink_and_drive/screens/passenger_dashboard.dart';
import 'package:drink_and_drive/screens/first_page.dart';
import 'package:drink_and_drive/screens/login_page.dart';
import 'package:drink_and_drive/screens/registration_page.dart';
import 'package:drink_and_drive/screens/ride_tracking_page.dart';
import 'package:flutter/material.dart';

void main() async {
  runApp(
    MaterialApp(
      initialRoute: "/",
      routes: {
        '/': (context) => const FirstPage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegistrationPage(),
        '/driver_dashboard': (context) => DriverDashboard(),
        '/passenger_dashboard': (context) => const PassengerDashboard(),
        '/job_page': (context) => JobPage(jobId: ''), // Dynamic jobId
        '/completed_jobs': (context) => CompletedJobsPage(),
        '/ride_tracking': (context) =>
            const RideTrackingPage(jobId: '', driverId: ''),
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
