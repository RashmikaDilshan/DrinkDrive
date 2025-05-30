import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drink_and_drive/screens/driver_dashboard.dart';
import 'package:drink_and_drive/screens/first_page.dart';
import 'package:drink_and_drive/screens/passenger_dashboard.dart';
import 'package:drink_and_drive/screens/registration_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Background message: ${message.notification?.title}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await FirebaseMessaging.instance.requestPermission();
  // Set up FCM
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  await messaging.requestPermission();
  final token = await messaging.getToken();
  // Save FCM token to Firestore for authenticated users
  FirebaseMessaging.onMessage.listen((message) {
    print('Foreground message: ${message.notification?.title}');
    // TODO: Display notification in UI (requires context)
  });
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DriveMate',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(82, 91, 91, 90),
            foregroundColor: Colors.white,
            minimumSize: const Size(350, 50),
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
        useMaterial3: true,
      ),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            // Save FCM token after login
            FirebaseMessaging.instance.getToken().then((token) {
              if (token != null && snapshot.data != null) {
                FirebaseFirestore.instance
                    .collection('users')
                    .doc(snapshot.data!.uid)
                    .update({'fcmToken': token});
              }
            });

            return FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('users')
                  .doc(snapshot.data!.uid)
                  .get(),
              builder: (context, userSnapshot) {
                if (userSnapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (userSnapshot.hasData && userSnapshot.data!.exists) {
                  final role = userSnapshot.data!.get('role');
                  return role == 'driver'
                      ? DriverDashboard()
                      : const PassengerDashboard();
                }
                return const FirstPage();
              },
            );
          }
          return const FirstPage();
        },
      ),
      routes: {
        '/register': (context) => const RegistrationPage(),
      },
    );
  }
}
