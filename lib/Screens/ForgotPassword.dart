
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Screens/ResetPassword.dart';

import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/ConnectivityUtil.dart';
import '../Constants/HttpService.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({Key? key}) : super(key: key);

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {

  TextStyle basicText = TextStyle(
      fontSize: 17.0, fontWeight: FontWeight.w700, color: AppColors.blackColor);

  TextStyle smallText = TextStyle(
      fontSize: 13.0,
      fontWeight: FontWeight.w500,
      color: AppColors.fontColors);

  TextStyle editText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w600, color: AppColors.blackColor);

  TextStyle hintText = TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
      color: AppColors.fontGrayColors);

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  bool _enableBtn = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent, // Make AppBar transparent
            elevation: 0, // Optional: Remove shadow
            title: Row(
              children: [
                InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: SvgPicture.asset(
                      'assets/backArrow.svg',
                      height: 28,
                    )),
                const SizedBox(
                  width: 5,
                ),
                Text(
                  'Back',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor),
                ),
              ],
            ),
            automaticallyImplyLeading: false,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, 20, 15, 2),
              child: Form(
                key: formKey,
                onChanged: () =>
                    setState(() => _enableBtn = formKey.currentState!.validate()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                 // Center(child: ConstImage().buildImage('loginLogo.png', 190,50)),
                  const SizedBox(
                    height: 15,
                  ),
                  Text(
                    'Forgot password',
                    style: basicText,
                  ),
                  const SizedBox(
                    height: 17,
                  ),
                  Text(
                    'Enter the email associated with your account to reset your password.',
                    textAlign: TextAlign.start,
                    style: smallText,
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                      Text.rich(
                        textAlign: TextAlign.center,
                        TextSpan(
                          children: [
                            TextSpan(text: 'Email ',
                              style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackColor),),
                            TextSpan(
                              text: '*',
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w500,
                                color: AppColors.redColor,
                              ),
                            ),

                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                  TextFormField(
                    controller: emailController,
                    style: editText,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'example@example.com',
                      hintStyle:
                      TextStyle(fontSize: 14, color: AppColors.fontGrayColors),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7),
                        borderSide: BorderSide(
                          width: 0,
                          color: AppColors.blackColor.withOpacity(.5),
                          style: BorderStyle.none,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: AppColors.blackColor.withOpacity(.5),
                            width: 1.0),
                        borderRadius: BorderRadius.circular(7.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: AppColors.blackColor.withOpacity(.5),
                            width: 1.0),
                        borderRadius: BorderRadius.circular(7.0),
                      ),
                      filled: true,
                      fillColor: AppColors.whiteColor,
                      contentPadding: const EdgeInsets.all(7),
                    ),
                   // validator: _validateEmail
                  ),
                  const SizedBox(
                    height: 60,
                  ),
                  buildLoginView(),
                      const SizedBox(
                        height: 70,
                      ),

                ]),
              ),
            ),
          ),
        ),
        if (isLoading)
          Center(
            child: CircularProgressIndicator(
              color: AppColors.themeColor,
            ),
          )
      ],
    );
  }

  Widget buildLoginView() => Center(
    child: SizedBox(
      width: MediaQuery.of(context).size.width - 40,
      height: 50,
      child: TextButton(
        style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(_enableBtn
                ? AppColors.themeColor
                : AppColors.themeColor),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ))),
        onPressed: () {
          setState(() {
           // Get.to(() => const ResetPassword(),arguments: ['data']);
            if(_enableBtn) {
              _checkConnectivity();
            }else{
              formKey.currentState!.validate();
            }
          });
        },
        child:
        const Text('Send OTP', style: TextStyle(color: Colors.white)),
      ),
    ),
  );


  /// ----------------------- Get Forgot Api Response ------------------------ ///

  _getResponse() async {
    try {
      dynamic data = {
        "email": emailController.text,
      };
      var jsonParam = json.encode(data);
      HttpService.postJson(BaseUrl.forgotPassword,jsonParam).then((
          response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          isLoading = false;
          //if (responseJson['status']) {
          if (response.statusCode == 200) {
            debugPrint(responseJson.toString());
            //SharedPreference.putString('isOtp', '2');
            Fluttertoast.showToast(
                msg: 'New password are send on your email',
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                timeInSecForIosWeb: 1,
                backgroundColor: AppColors.themeColor,
                textColor: Colors.black,
                fontSize: 16.0);
            Get.back();
            var data = {
              'email': emailController.text.trim(),
            };
           // Get.off(() => const Otp(),arguments: [data]);

          } else {
            if (response.statusCode == 403 || response.statusCode == 404) {
              Fluttertoast.showToast(
                  msg: responseJson['error'],
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  timeInSecForIosWeb: 1,
                  backgroundColor: AppColors.themeColor,
                  textColor: Colors.black,
                  fontSize: 16.0);
            }
          }
        });
      });
    } on Exception catch (_, e) {
      debugPrint('$e');
    }
  }

  String? _validateEmailPhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a value';
    }

    // Regex for email validation
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    // Regex for phone number validation
    final phoneRegex = RegExp(r'^\+?[0-9]{10,15}$');

    if (!emailRegex.hasMatch(value) && !phoneRegex.hasMatch(value)) {
      return 'Please enter a valid email or phone number';
    }

    return null;
  }


  String? _validateEmail(String? value) {
    const pattern = r'^[^@\s]+@[^@\s]+\.[^@\s]+$';
    final regExp = RegExp(pattern);

    if (value == null || value.isEmpty) {
      return 'Please enter an email';
    } else if (!regExp.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }
// ------------ Check Internet Connection -------------- ///

  Future<void> _checkConnectivity() async {
    bool isConnected = await ConnectivityUtil.checkConnectivity(context);
    setState(() {
      if (isConnected) {
        setState(() {
          isLoading = true;
        });
        _getResponse();

      }
    });
  }
}
