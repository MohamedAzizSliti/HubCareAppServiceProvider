
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Constants/ConstImage.dart';
import 'package:hubcare_service_provider/Screens/HomeScreen.dart';
import '../Constants/ColorCodes.dart';

class DocSubmitSuccessfully extends StatefulWidget {
  const DocSubmitSuccessfully({super.key});

  @override
  State<DocSubmitSuccessfully> createState() => _DocSubmitSuccessfullyState();
}

class _DocSubmitSuccessfullyState extends State<DocSubmitSuccessfully> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.only(left: 30,right: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50,),
            Image.asset('assets/splashLogo.png',height: 100,width: 120,),
            SizedBox(height: 40,),
            ConstImage().buildSvgImage('success.svg', 200),

            Text(
              'Your documents have been successfully submitted!',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 17.0,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor),
            ),
            const SizedBox(
              height: 15,
            ),
            Text(
              "Our team is reviewing your application. You’ll be notified once your verification is complete",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 12.0,
                  fontWeight: FontWeight.w500,
                  color: AppColors.fontLiteColors),
            ),
            const SizedBox(
              height: 25,
            ),
            InkWell(
              onTap: () {
                Get.offAll(()=> HomeScreen());
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Go to Home',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.themeColor),
                ),
              ),
            )
          ],
        ),
      )),
    );
  }
}
