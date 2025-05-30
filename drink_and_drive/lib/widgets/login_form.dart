import 'package:drink_and_drive/services/auth_service.dart';
import 'package:drink_and_drive/widgets/cbtn.dart';
import 'package:drink_and_drive/widgets/ctxt.dart';
import 'package:flutter/material.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  LoginFormState createState() => LoginFormState();
}

class LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (value.contains(' ') || !value.contains('@') || !value.contains('.')) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.contains(' ') || value.length < 8) {
      return 'Password must be at least 8 characters long with no spaces';
    }
    return null;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            width: 380,
            child: TextFormField(
              controller: _emailController,
              validator: _validateEmail,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(70),
                ),
                hintText: "Email",
                hintStyle:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            width: 380,
            child: TextFormField(
              controller: _passwordController,
              validator: _validatePassword,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(70),
                ),
                hintText: "Password",
                hintStyle:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                suffixIcon: IconButton(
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
          const SizedBox(height: 20),
          CtmText(
            sampleTxt: "Forgot name or password?",
            sampleTxtColor: Colors.black,
            fontSize: 14,
            backgroungColor: Colors.white,
            alignment: Alignment.center,
          ),
          const SizedBox(height: 15),
          CtmButton(
            btnName: "Login",
            btnColor: const Color.fromARGB(82, 56, 55, 55),
            fontSize: 18,
            onTap: () async {
              if (_formKey.currentState!.validate()) {
                try {
                  await AuthService().loginUser(
                    _emailController.text,
                    _passwordController.text,
                  );
                  Navigator.pushNamed(context, '/reservation_booking');
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(e.toString())),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
