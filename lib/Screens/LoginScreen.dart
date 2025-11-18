
import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Screens/ForgotPassword.dart';
import 'package:hubcare_service_provider/Screens/HomeScreen.dart';
import 'package:hubcare_service_provider/Screens/SignUpScreen.dart';

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/ConnectivityUtil.dart';
import '../Constants/HttpService.dart';
import '../Constants/InputField.dart';
import '../Constants/SharedPreference.dart';
import '../Controller/RegisterationController.dart';
import '../Widgets/button_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextStyle smallText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w500, color: AppColors.blackColor);
  TextStyle editText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w600, color: AppColors.blackColor);

  RegisterationController registrationController = Get.put(RegisterationController());

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool _passwordVisible = false;
  bool isLoading = false;
  var deviceType = "";
  var deviceToken = "";

  @override
  void initState() {
    getFirebaseToken();
    super.initState();

  }

  getFirebaseToken(){
    // Skip Firebase if not initialized
    if (Firebase.apps.isEmpty) {
      debugPrint("Firebase not initialized, skipping token");
      deviceToken = ""; // Set empty token if Firebase is not available
      return;
    }
    
    try {
      FirebaseMessaging.instance.requestPermission();
      FirebaseMessaging.instance.getToken().then((value) {
        if (value != null) {
          String token = value;
          deviceToken = token;
          debugPrint(" FirebaseToken == $token");
        }
      }).catchError((error) {
        debugPrint("Firebase token error: $error");
        deviceToken = ""; // Set empty token if Firebase fails
      });
    } catch (e) {
      debugPrint("Firebase error: $e");
      deviceToken = ""; // Set empty token if Firebase fails
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: SafeArea(child: SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/Loginbg.png'),
                    fit: BoxFit.cover)
              ),
              child: Column(
                 crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 120,),
                    Image.asset('assets/splashLogo.png',height: 100,width: 120,),
                   // Expanded(child: SizedBox(height: 0,)),
                    Container(
                      margin: const EdgeInsets.only(top: 55),
                      width: double.infinity,
                     // width: MediaQuery.of(context).size.width,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.whiteColor, AppColors.whiteColor], // Gradient colors
                            begin: Alignment.topLeft, // Starting point
                            end: Alignment.bottomRight, // Ending point
                          ),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(18),topRight: Radius.circular(18)), // Optional: Rounded corners
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 17,right: 17),
                          child: Form(
                            key: formKey,
                            onChanged:()=> formKey.currentState!.validate(),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                              const SizedBox(height: 20,),
                              Text(
                                'Login',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              const SizedBox(height: 10,),
                              Text(
                                'Login to manage you account through Mail ID and Password',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 13.0,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.fontLiteColors),
                              ),
                              const SizedBox(height: 20,),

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
                                    height: 7,
                                  ),
                                  TextFormField(
                                    controller: emailController,
                                    style: smallText,
                                    decoration: InputField().inputDecoration(
                                        'Enter your mail id',
                                        AppColors.whiteColor,
                                        AppColors.blackColor.withOpacity(.5)),
                                    validator: _validateEmail
                                  ),
                                  const SizedBox(height: 20,),
                                  Text.rich(
                                    textAlign: TextAlign.center,
                                    TextSpan(
                                      children: [
                                        TextSpan(text: 'Password ',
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
                                    height: 7,
                                  ),
                                  TextFormField(
                                    controller: passwordController,
                                      keyboardType: TextInputType.visiblePassword,
                                      obscureText: _passwordVisible ? false : true,
                                    decoration: InputDecoration(
                                      hintText: 'Enter password',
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
                                      fillColor: Colors.white.withOpacity(.2),
                                      counterText: "",
                                      contentPadding: const EdgeInsets.all(7),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          // Based on passwordVisible state choose the icon
                                          _passwordVisible
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                         // color: Theme.of(context).primaryColorDark,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            _passwordVisible = !_passwordVisible;
                                          });
                                        },
                                      ),
                                    ),
                                    validator: _validatePassword

                                  ),
                                  const SizedBox(
                                    height: 1,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap:(){
                                          Get.to(() => const ForgotPassword(),arguments: ['data']);
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(
                                            'Forgot Password',
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                                fontSize: 13.0,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.blueColor),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                              const SizedBox(height: 30,),
                              ButtonWidget(text: 'Login', onPressed: (){
                               // Get.to(()=> HomeScreen());
                                if(formKey.currentState!.validate()) {
                                    _checkConnectivity();

                                }
                              }),
                              const SizedBox(height: 18,),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(right: 5),
                                    height: 1,
                                    width: MediaQuery.of(context).size.width / 2 - 76,
                                    color: AppColors.inputColor,
                                  ),
                                  Text(
                                    'or Continue with',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.fontLiteColors),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(left: 5),
                                    height: 1,
                                    width: MediaQuery.of(context).size.width / 2 - 76,
                                    color: AppColors.inputColor,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 17,),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    //_checkConnectivity();
                                  });
                                  registrationController.signInWithGoogle();
                                },
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: AppColors.fontLiteColors,),
                                      color: AppColors.whiteColor,
                                      shape: BoxShape.rectangle,
                                      borderRadius:
                                      const BorderRadius
                                          .all(Radius.circular(7.0)),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset('assets/google.svg',height: 18,),
                                          const SizedBox(width: 7,),
                                          Text(
                                            'Continue with Google',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.blackColor),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 19,),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Don’t have an account?',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.blackColor),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          Get.to(()=> SignUpScreen(),arguments: ['1']);
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(
                                            'Sign Up',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.themeColor),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                              const SizedBox(height: 19,),
                            ]),
                          ),
                        ),
                      ),
                    ),

                  ],
                ),
            ),
          )),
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


  /// ----------------------- Login Api Response ------------------------ ///

  loginResponse() async {
    try {
     var jsonObject = {
        "email": emailController.text,
        "password": passwordController.text,
        "device_type": deviceType,
        "device_token": deviceToken,
      };
     var jsonParam = json.encode(jsonObject);
     // debugPrint(BaseUrl.sendOtp);
      debugPrint("Map = $jsonObject");
      HttpService.postJson(BaseUrl.login, jsonParam).then((response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          setState(() {
            isLoading = false;
          });
          if (responseJson['status'] == true) {
            debugPrint(jsonEncode(responseJson));

              String token = responseJson['data']['token'];
              String userId = responseJson['data']['userId'].toString();
              String categoryId = responseJson['data']['categoryId'].toString();

              debugPrint(responseJson.toString());
            SharedPreference.putString(AppConstants.loginToken, token);
            SharedPreference.putBool(AppConstants.isLogin, true);
            SharedPreference.putString(AppConstants.userId, userId);
            SharedPreference.putString(AppConstants.categoryId, categoryId);
            Get.offAll(()=> HomeScreen());


          } else {
            Fluttertoast.showToast(
                msg: responseJson['message'],
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                timeInSecForIosWeb: 1,
                backgroundColor: AppColors.themeColor,
                textColor: Colors.white,
                fontSize: 15.0);
          }
        });
      });
    } on Exception catch (_, e) {
      debugPrint('$e');
    }
  }

  /// ------------ Check Internet Connection -------------- ///

  Future<void> _checkConnectivity() async {
    bool isConnected = await ConnectivityUtil.checkConnectivity(context);
    setState(() {
      if (isConnected) {
        setState(() {
          isLoading = true;
        });
        loginResponse();
      }
    });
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


  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }
}
