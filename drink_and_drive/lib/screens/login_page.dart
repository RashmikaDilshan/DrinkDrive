import 'package:drink_and_drive/services/auth_service.dart';
import 'package:drink_and_drive/widgets/login_form.dart';
import 'package:drink_and_drive/widgets/Custom_TEXT.dart';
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 0),
            SmallImage(
              imgPath: "lib/assets/driverLogo.png",
              height: 150,
              width: 150,
            ),
            SizedBox(height: 10),
            LoginForm(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: SmallImage(
                    imgPath: "lib/assets/googleLogo.png",
                    height: 40,
                    width: 40,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  iconSize: 50,
                  icon: SmallImage(
                    imgPath: "lib/assets/facebook.png",
                    height: 35,
                    width: 40,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  iconSize: 50,
                  icon: SmallImage(
                    imgPath: "lib/assets/appleLogo.png",
                    height: 70,
                    width: 70,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: CustomText(
                backgroundColor: Colors.white,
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
