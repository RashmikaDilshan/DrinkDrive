import 'package:drink_and_drive/screens/login_page.dart';
import 'package:drink_and_drive/screens/registration_page.dart';
import 'package:flutter/material.dart';

//This is first page of application
class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromRGBO(0, 0, 0, 1),
        appBar: AppBar(
          toolbarHeight: 150,
          title: SmallImage(
            imgPath: "lib/assets/topicLogo.png",
            height: 250,
            width: 250,
          ),
          centerTitle: true,
          backgroundColor: Colors.black,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                CustomText(
                  sampleTxt: "YOUR" + "\n" + "PROFESSIONAL",
                  sampleTxtColor: const Color.fromRGBO(126, 126, 126, 126),
                  padding: EdgeInsets.only(left: 15),
                ),
                CustomText(
                  sampleTxt: "DRINK DRIVE" + "\n" + "PARTNER",
                  sampleTxtColor: Colors.white,
                  fontSize: 52,
                  padding: EdgeInsets.only(left: 15),
                ),
              ],
            ),
            Column(
              children: [
                CustomButton(
                  btnName: "Login",
                  btnColor: const Color.fromARGB(82, 91, 91, 90),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LoginPage()),
                    );
                  },
                  fontSize: 20,
                ),
                SizedBox(height: 20),
                CustomButton(
                  btnName: "Register",
                  btnColor: const Color.fromARGB(82, 91, 91, 90),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const RegistrationPage()),
                    );
                  },
                  fontSize: 20,
                ),
              ],
            ),
            Column(
              children: [
                CustomText(
                  sampleTxt:
                      "By pressing on ... Continue with... you agree to our ",
                  sampleTxtColor: Colors.white,
                  fontSize: 14,
                  padding: EdgeInsets.all(0),
                  alignment: Alignment.bottomCenter,
                ),
                CustomText(
                  sampleTxt: "Prvacy Policy and Terms and Condition",
                  sampleTxtColor: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  padding: EdgeInsets.all(0),
                  alignment: Alignment.bottomCenter,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SmallImage extends StatelessWidget {
  const SmallImage({
    super.key,
    required this.imgPath,
    this.height = 50,
    this.width = 50,
  });

  final String imgPath;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Image(image: AssetImage(imgPath), alignment: Alignment.center),
    );
  }
}

//custom Button widget
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.btnName,
    required this.btnColor,
    required this.onTap,
    this.fontSize = 16,
  });

  final String btnName;
  final Color btnColor;
  final double fontSize;

  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(350, 50),
        backgroundColor: btnColor,
        alignment: Alignment.center,
      ),
      child: Text(
        btnName,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}

//Custom text widget
class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.sampleTxt,
    required this.sampleTxtColor,
    this.fontSize = 48,
    this.fontWeight = FontWeight.normal,
    this.padding = const EdgeInsets.all(0),
    this.alignment = Alignment.centerLeft,
    this.backgroungColor = Colors.black,
  });
  final String sampleTxt;
  final Color sampleTxtColor;
  final double fontSize;
  final FontWeight fontWeight;
  final EdgeInsets padding;
  final Alignment alignment;
  final Color backgroungColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 700,
      alignment: alignment,
      padding: padding,
      decoration: BoxDecoration(color: backgroungColor),
      child: Text(
        sampleTxt,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: sampleTxtColor,
          fontSize: fontSize,
        ),
      ),
    );
  }
}

//Custom Text input Field with border
class TextInputForm extends StatelessWidget {
  const TextInputForm({
    super.key,
    this.hintTxt = "",
    this.fontSize = 18,
    this.fontWeight = FontWeight.bold,
  });
  final double fontSize;
  final FontWeight fontWeight;
  final String hintTxt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 15, right: 15),
      height: 50,
      width: 380,
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(70),
            gapPadding: 4,
          ),
          hintText: hintTxt,
          hintStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
