import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:drink_and_drive/screens/login_page.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../widgets/text_input_form.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  _RegistrationPageState createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ageController = TextEditingController();
  final _mobileController = TextEditingController();
  final _vehicleNumberController = TextEditingController();
  String _role = 'Passenger';
  String? _gender;
  File? _licenseFront;
  File? _licenseBack;
  File? _vehiclePhoto;
  File? _driverPhoto;

  // Validate email format
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  // Validate password (min 8 characters, no spaces)
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.contains(' ')) {
      return 'Password cannot contain spaces';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  // Pick image from gallery
  Future<void> _pickImage(String type) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        if (type == 'licenseFront') {
          _licenseFront = File(pickedFile.path);
        } else if (type == 'licenseBack') {
          _licenseBack = File(pickedFile.path);
        } else if (type == 'vehiclePhoto') {
          _vehiclePhoto = File(pickedFile.path);
        } else if (type == 'driverPhoto') {
          _driverPhoto = File(pickedFile.path);
        }
      });
    }
  }

  // Handle form submission
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_role == 'Driver' &&
          (_licenseFront == null ||
              _licenseBack == null ||
              _vehiclePhoto == null ||
              _driverPhoto == null)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please upload all driver photos')),
        );
        return;
      }
      // TODO: Integrate with Firebase to save user data
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const CtmText(
          sampleTxt: 'Register',
          sampleTxtColor: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CtmText(
                  sampleTxt: 'Create Your Account',
                  sampleTxtColor: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  alignment: Alignment.center,
                ),
                const SizedBox(height: 20),
                // Common fields
                TextInputForm(
                  hintTxt: 'Username',
                  controller: _usernameController,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter a username' : null,
                ),
                const SizedBox(height: 16),
                TextInputForm(
                  hintTxt: 'Email',
                  controller: _emailController,
                  validator: _validateEmail,
                ),
                const SizedBox(height: 16),
                TextInputForm(
                  hintTxt: 'Password',
                  controller: _passwordController,
                  validator: _validatePassword,
                  obscureText: true,
                ),
                const SizedBox(height: 16),
                TextInputForm(
                  hintTxt: 'Age',
                  controller: _ageController,
                  validator: (value) {
                    if (value!.isEmpty) return 'Please enter your age';
                    if (int.tryParse(value) == null || int.parse(value) < 18) {
                      return 'Age must be a number and at least 18';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    hintText: 'Select Gender',
                    hintStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Color.fromARGB(255, 255, 255, 255),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(70)),
                    ),
                  ),
                  value: _gender,
                  items: ['Male', 'Female'].map((String gender) {
                    return DropdownMenuItem<String>(
                      value: gender,
                      child: Text(gender,
                          style: const TextStyle(
                              color: Color.fromARGB(255, 128, 126, 126))),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() => _gender = value),
                  validator: (value) =>
                      value == null ? 'Please select a gender' : null,
                ),
                const SizedBox(height: 16),
                // Role selection
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    hintText: 'Select Role',
                    hintStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.grey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(70)),
                    ),
                  ),
                  value: _role,
                  items: ['Passenger', 'Driver'].map((String role) {
                    return DropdownMenuItem<String>(
                      value: role,
                      child: Text(role,
                          style: const TextStyle(
                              color: Color.fromARGB(255, 94, 93, 93))),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() => _role = value!),
                ),
                const SizedBox(height: 16),
                // Passenger-specific field
                if (_role == 'Passenger')
                  TextInputForm(
                    hintTxt: 'Mobile Number',
                    controller: _mobileController,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your mobile number';
                      }
                      if (!RegExp(r'^\d{10}$').hasMatch(value)) {
                        return 'Enter a valid 10-digit mobile number';
                      }
                      return null;
                    },
                  ),
                // Driver-specific fields
                if (_role == 'Driver') ...[
                  TextInputForm(
                    hintTxt: 'Vehicle Number',
                    controller: _vehicleNumberController,
                    validator: (value) =>
                        value!.isEmpty ? 'Please enter vehicle number' : null,
                  ),
                  const SizedBox(height: 16),
                  CtmButton(
                    btnName: 'Upload License Front',
                    btnColor: Colors.grey,
                    onTap: () => _pickImage('licenseFront'),
                    fontSize: 16,
                  ),
                  if (_licenseFront != null)
                    const CtmText(
                      sampleTxt: 'License Front Uploaded',
                      sampleTxtColor: Colors.green,
                      fontSize: 14,
                    ),
                  const SizedBox(height: 16),
                  CtmButton(
                    btnName: 'Upload License Back',
                    btnColor: Colors.grey,
                    onTap: () => _pickImage('licenseBack'),
                    fontSize: 16,
                  ),
                  if (_licenseBack != null)
                    const CtmText(
                      sampleTxt: 'License Back Uploaded',
                      sampleTxtColor: Colors.green,
                      fontSize: 14,
                    ),
                  const SizedBox(height: 16),
                  CtmButton(
                    btnName: 'Upload Vehicle Photo',
                    btnColor: Colors.grey,
                    onTap: () => _pickImage('vehiclePhoto'),
                    fontSize: 16,
                  ),
                  if (_vehiclePhoto != null)
                    const CtmText(
                      sampleTxt: 'Vehicle Photo Uploaded',
                      sampleTxtColor: Colors.green,
                      fontSize: 14,
                    ),
                  const SizedBox(height: 16),
                  CtmButton(
                    btnName: 'Upload Driver Photo',
                    btnColor: Colors.grey,
                    onTap: () => _pickImage('driverPhoto'),
                    fontSize: 16,
                  ),
                  if (_driverPhoto != null)
                    const CtmText(
                      sampleTxt: 'Driver Photo Uploaded',
                      sampleTxtColor: Colors.green,
                      fontSize: 14,
                    ),
                ],
                const SizedBox(height: 20),
                CtmButton(
                  btnName: 'Register',
                  btnColor: const Color.fromARGB(82, 91, 91, 90),
                  onTap: _submitForm,
                  fontSize: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _ageController.dispose();
    _mobileController.dispose();
    _vehicleNumberController.dispose();
    super.dispose();
  }
}
