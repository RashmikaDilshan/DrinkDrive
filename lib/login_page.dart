import 'package:flutter/material.dart';

//This is login page of our application
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 255, 255, 255)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(height: 0),
            SmallImage(
              imgPath: "assets/images/driverLogo.png",
              height: 150,
              width: 150,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10),
                TextInputForm(hintTxt: "username"),
                SizedBox(height: 20),
                TextInputForm(hintTxt: "password"),
                CustomText(
                  sampleTxt: "Forget name or password",
                  sampleTxtColor: const Color.fromARGB(255, 0, 0, 0),
                  fontSize: 14,
                  backgroungColor: Colors.white,
                  alignment: Alignment.bottomCenter,
                ),
              ],
            ),
            CustomButton(
              btnName: "Login",
              btnColor: const Color.fromARGB(82, 56, 55, 55),
              onTap: () {},
              fontSize: 18,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: SmallImage(
                    imgPath: "assets/images/googleLogo.png",
                    height: 40,
                    width: 40,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  iconSize: 50,
                  icon: SmallImage(
                    imgPath: "assets/images/facebook.png",
                    height: 35,
                    width: 40,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  iconSize: 50,
                  icon: SmallImage(
                    imgPath: "assets/images/appleLogo.png",
                    height: 70,
                    width: 70,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: CustomText(
                backgroungColor: Colors.white,
                sampleTxt: "New to DriveMate? Register",
                sampleTxtColor: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.normal,
                alignment: Alignment.bottomCenter,
              ),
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
