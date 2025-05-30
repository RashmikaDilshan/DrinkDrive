import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await initializeFirestore();
}

Future<void> initializeFirestore() async {
  final firestore = FirebaseFirestore.instance;

  try {
    // Create a sample user (driver)
    await firestore.collection('users').doc('testDriverId').set({
      'username': 'John Doe',
      'email': 'john@example.com',
      'role': 'driver',
      'age': 30,
      'gender': 'male',
      'vehicleNumber': 'ABC123',
      'licenseFrontUrl':
          'https://firebasestorage.googleapis.com/test/licenseFront.jpg',
      'licenseBackUrl':
          'https://firebasestorage.googleapis.com/test/licenseBack.jpg',
      'vehiclePhotoUrl':
          'https://firebasestorage.googleapis.com/test/vehicle.jpg',
      'driverPhotoUrl':
          'https://firebasestorage.googleapis.com/test/driver.jpg',
      'location': {'lat': 37.7749, 'lng': -122.4194},
      'fcmToken': 'sample_fcm_token',
      'createdAt': FieldValue.serverTimestamp(),
      'lastLogin': FieldValue.serverTimestamp(),
    });

    // Create a sample user (passenger)
    await firestore.collection('users').doc('testPassengerId').set({
      'username': 'Jane Smith',
      'email': 'jane@example.com',
      'role': 'passenger',
      'age': 25,
      'gender': 'female',
      'mobileNumber': '1234567890',
      'location': {'lat': 37.7849, 'lng': -122.4294},
      'fcmToken': 'sample_fcm_token',
      'createdAt': FieldValue.serverTimestamp(),
      'lastLogin': FieldValue.serverTimestamp(),
    });

    // Create a sample job
    await firestore.collection('jobs').add({
      'passengerId': 'testPassengerId',
      'driverId': null,
      'pickupLocation': {'lat': 37.7749, 'lng': -122.4194},
      'dropoffLocation': {'lat': 37.7849, 'lng': -122.4294},
      'status': 'pending',
      'paymentAmount': 1500, // $15.00
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Create a sample completed job
    await firestore.collection('completedJobs').doc('testJobId').set({
      'customerId': 'testPassengerId',
      'driverId': 'testDriverId',
      'pickupLocation': {'lat': 37.7749, 'lng': -122.4194},
      'dropoffLocation': {'lat': 37.7849, 'lng': -122.4294},
      'paymentAmount': 1500, // $15.00
      'rating': 4.5,
      'comment': 'Great driver!',
      'completedAt': FieldValue.serverTimestamp(),
    });

    print('Firestore structure initialized successfully.');
  } catch (e) {
    print('Error initializing Firestore: $e');
  }
}
