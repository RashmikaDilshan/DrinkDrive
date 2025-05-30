import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drink_and_drive/services/auth_service.dart';
import 'package:drink_and_drive/services/storage_services.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  RegistrationPageState createState() => RegistrationPageState();
}

class RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _vehicleNumberController =
      TextEditingController();
  int? _age;
  String? _gender;
  String? _role;
  File? _licenseFront;
  File? _licenseBack;
  File? _vehiclePhoto;
  File? _driverPhoto;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(String type) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        if (type == 'licenseFront') _licenseFront = File(pickedFile.path);
        if (type == 'licenseBack') _licenseBack = File(pickedFile.path);
        if (type == 'vehiclePhoto') _vehiclePhoto = File(pickedFile.path);
        if (type == 'driverPhoto') _driverPhoto = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Register"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(hintText: "Username"),
                style: const TextStyle(color: Colors.white),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter a username' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(hintText: "Email"),
                style: const TextStyle(color: Colors.white),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Enter an email';
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(hintText: "Password"),
                style: const TextStyle(color: Colors.white),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Enter a password';
                  if (value.length < 8)
                    return 'Password must be at least 8 characters';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(hintText: "Role"),
                dropdownColor: Colors.grey[900],
                style: const TextStyle(color: Colors.white),
                items: ['driver', 'passenger']
                    .map((role) =>
                        DropdownMenuItem(value: role, child: Text(role)))
                    .toList(),
                onChanged: (value) => setState(() => _role = value),
                validator: (value) => value == null ? 'Select a role' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(hintText: "Age"),
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.number,
                onChanged: (value) => _age = int.tryParse(value),
                validator: (value) =>
                    value == null || int.tryParse(value) == null
                        ? 'Enter a valid age'
                        : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(hintText: "Gender"),
                dropdownColor: Colors.grey[900],
                style: const TextStyle(color: Colors.white),
                items: ['male', 'female']
                    .map((gender) =>
                        DropdownMenuItem(value: gender, child: Text(gender)))
                    .toList(),
                onChanged: (value) => setState(() => _gender = value),
                validator: (value) => value == null ? 'Select a gender' : null,
              ),
              if (_role == 'driver') ...[
                const SizedBox(height: 20),
                TextFormField(
                  controller: _vehicleNumberController,
                  decoration: const InputDecoration(hintText: "Vehicle Number"),
                  style: const TextStyle(color: Colors.white),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Enter a vehicle number'
                      : null,
                ),
                const SizedBox(height: 20),
                CtmButton(
                  btnName: "Upload License Front",
                  btnColor: const Color.fromARGB(82, 91, 91, 90),
                  onTap: () => _pickImage('licenseFront'),
                ),
                const SizedBox(height: 20),
                CtmButton(
                  btnName: "Upload License Back",
                  btnColor: const Color.fromARGB(82, 91, 91, 90),
                  onTap: () => _pickImage('licenseBack'),
                ),
                const SizedBox(height: 20),
                CtmButton(
                  btnName: "Upload Vehicle Photo",
                  btnColor: const Color.fromARGB(82, 91, 91, 90),
                  onTap: () => _pickImage('vehiclePhoto'),
                ),
                const SizedBox(height: 20),
                CtmButton(
                  btnName: "Upload Driver Photo",
                  btnColor: const Color.fromARGB(82, 91, 91, 90),
                  onTap: () => _pickImage('driverPhoto'),
                ),
              ] else ...[
                const SizedBox(height: 20),
                TextFormField(
                  controller: _mobileNumberController,
                  decoration: const InputDecoration(hintText: "Mobile Number"),
                  style: const TextStyle(color: Colors.white),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Enter a mobile number'
                      : null,
                ),
              ],
              const SizedBox(height: 20),
              CtmButton(
                btnName: "Register",
                btnColor: const Color.fromARGB(82, 240, 116, 85),
                onTap: () async {
                  if (_formKey.currentState!.validate()) {
                    try {
                      // Register user with AuthService
                      await AuthService().registerUser(
                        email: _emailController.text,
                        password: _passwordController.text,
                        username: _usernameController.text,
                        role: _role!,
                        age: _age!,
                        gender: _gender!,
                        mobileNumber: _role == 'passenger'
                            ? _mobileNumberController.text
                            : null,
                        vehicleNumber: _role == 'driver'
                            ? _vehicleNumberController.text
                            : null,
                        fcmToken: await FirebaseMessaging.instance.getToken(),
                      );

                      // Upload driver photos if applicable
                      if (_role == 'driver') {
                        final userId = FirebaseAuth.instance.currentUser!.uid;
                        String? licenseFrontUrl;
                        String? licenseBackUrl;
                        String? vehiclePhotoUrl;
                        String? driverPhotoUrl;

                        if (_licenseFront != null) {
                          licenseFrontUrl = await StorageService().uploadPhoto(
                              _licenseFront!, userId, 'licenseFront');
                        }
                        if (_licenseBack != null) {
                          licenseBackUrl = await StorageService().uploadPhoto(
                              _licenseBack!, userId, 'licenseBack');
                        }
                        if (_vehiclePhoto != null) {
                          vehiclePhotoUrl = await StorageService().uploadPhoto(
                              _vehiclePhoto!, userId, 'vehiclePhoto');
                        }
                        if (_driverPhoto != null) {
                          driverPhotoUrl = await StorageService().uploadPhoto(
                              _driverPhoto!, userId, 'driverPhoto');
                        }

                        // Update Firestore with photo URLs
                        await FirebaseFirestore.instance
                            .collection('users')
                            .doc(userId)
                            .update({
                          'licenseFrontUrl': licenseFrontUrl,
                          'licenseBackUrl': licenseBackUrl,
                          'vehiclePhotoUrl': vehiclePhotoUrl,
                          'driverPhotoUrl': driverPhotoUrl,
                        });
                      }

                      // Sign out to require login

                      await AuthService().signOut();
                      print('Registration successful, signing out');

                      // Redirect to login page
                      if (mounted) {
                        Navigator.pushReplacementNamed(context, '/login');
                        print('Navigating to /login');
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Registration failed: $e')),
                        );
                      }
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
