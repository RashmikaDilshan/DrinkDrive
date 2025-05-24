import 'package:flutter/material.dart';
import 'package:drink_and_drive/widgets/Custom_BTN.dart';
import 'package:drink_and_drive/widgets/Custom_TEXT.dart';

// Define a custom Form widget.
class LoginForm extends StatefulWidget {
  const LoginForm({
    super.key,
    this.hintTxt = "",
    this.fontSize = 18,
    this.fontWeight = FontWeight.bold,
  });
  final double fontSize;
  final FontWeight fontWeight;
  final String hintTxt;

  @override
  LoginFormState createState() {
    return LoginFormState();
  }
}

// Define a corresponding State class.
// This class holds data related to the form.
class LoginFormState extends State<LoginForm> {
  // Create a global key that uniquely identifies the Form widget
  // and allows validation of the form.
  // Note: This is a `GlobalKey<FormState>`,
  // not a GlobalKey<MyCustomFormState>.
  final _formKey = GlobalKey<FormState>();

  //Hide password by default
  bool _obscurePassword = true;
  final TextEditingController _passwordController = TextEditingController();

  // Email validation (no spaces and contains "@" and ".")
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (value.contains(' ')) {
      return 'Email cannot contain spaces';
    }
    if (!value.contains('@') || !value.contains('.')) {
      return 'Enter a valid email';
    }
    return null;
  }

// Password validation (no spaces, min 8 characters)
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.contains(' ')) {
      return 'Password cannot contain spaces';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    return null;
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Build a Form widget using the _formKey created above.
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.only(left: 15, right: 15),
            width: 380,
            child: TextFormField(
              validator: _validateEmail,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(70),
                  gapPadding: 4,
                ),
                hintText: "username",
                hintStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.only(left: 15, right: 15),
            width: 380,
            child: TextFormField(
              validator: _validatePassword,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(70),
                  gapPadding: 4,
                ),
                hintText: "password",
                hintStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                suffixIcon: IconButton(
                  //This toggles visibility
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
            ),
          ),
          CustomText(
            sampleTxt: "Forgot name or password",
            sampleTxtColor: const Color.fromARGB(255, 0, 0, 0),
            fontSize: 14,
            backgroungColor: Colors.white,
            alignment: Alignment.bottomCenter,
          ),
          SizedBox(height: 15),
          CustomButton(
            btnName: "Login",
            btnColor: const Color.fromARGB(82, 56, 55, 55),
            onPressed: () {
              // Validate returns true if the form is valid, or false otherwise.
              if (_formKey.currentState!.validate()) {
                // If the form is valid, display a snackbar. In the real world,
                // you'd often call a server or save the information in a database.
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Processing Data')),
                );
              }
            },
            fontSize: 18,
          ),
        ],
      ),
    );
  }
}
