import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hubcare_service_provider/Constants/BaseUrl.dart';
import 'package:hubcare_service_provider/Screens/DocumentVerification.dart';
import 'package:hubcare_service_provider/Screens/SignUpScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../Constants/AppConstants.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/SharedPreference.dart';
import '../Screens/DocSubmitSuccessfully.dart';
import '../Screens/HomeScreen.dart';

class RegisterationController extends GetxController {

  /*TextEditingController companyController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController addressController = TextEditingController();*/

  final GoogleSignIn googleSignIn = GoogleSignIn(scopes: ["profile", "email"],);

  String? category;
  var deviceType ="";
  var deviceToken ="";
  var image1 ="";
  var image2 ="";
  var image3 ="";
  var image4 ="";
  var image5 ="";
  var token ="";
  Map<String, dynamic> userFields ={};

  var isLoading = false.obs;
  final Future _prefs = SharedPreferences.getInstance();


  Future registrationResponse() async{
    isLoading(true);
    /*Map<String, String> userImages = {
      "govtId": image1, // Profile picture
      "supportingDocument": image2,   // Cover image
      "nationalId": image3, // ID proof image
    };*/

    Map<String, String> userImages = {
      "govtId": image1, // QID sent in it
      "supportingDocument": image2,   // supporting docs
      "cr": image3, // CR
      "trade_doc": image4, // Trade Doc image
      "establishment_card": image5, // Establishment Card image
    };
debugPrint(BaseUrl.signUp);
    HttpService.multipartWithoutList(
      url_: BaseUrl.signUp,
      isToken: "2",
      token: "token",
      fields: userFields,
      images: userImages,
      onSuccess: (response) {
        isLoading(false);
        SharedPreference.putString(AppConstants.userId, response['userid']);

        SharedPreference.putString(AppConstants.loginToken, response['token']);
        SharedPreference.putBool(AppConstants.isLogin, true);
        Get.offAll(()=> DocSubmitSuccessfully());
        debugPrint("Profile updated successfully.");
      },
      onError: () {
        isLoading(false);
        debugPrint("Failed to update profile.");
      },
    );
  }

 Future updateResponse() async{
    isLoading(true);

    Map<String, String> userImages = {
      "govtId": image1, // Profile picture
      "supportingDocument": image2,   // Cover image
      "nationalId": image3, // ID proof image
    };
debugPrint(BaseUrl.updateProfile);
    HttpService.multipartWithPut(
      url_: BaseUrl.updateProfile,
      isToken: "1",
      token: token,
      fields: userFields,
      images: userImages,
      onSuccess: (response) {
        isLoading(false);
        SharedPreference.putBool(AppConstants.isLogin, true);
        Get.offAll(()=> DocSubmitSuccessfully());
        debugPrint("Profile updated successfully.");
      },
      onError: () {
        isLoading(false);
        debugPrint("Failed to update profile.");
      },
    );
  }



  /// ------------ Google SignIn -------------- ///

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleSignInAccount = await googleSignIn.signIn();
      final GoogleSignInAuthentication googleSignInAuthentication = await googleSignInAccount!.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );

      final UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      final User? user = userCredential.user;
      isLoading(true);
      var pData = {
        "sId": "${user!.providerData[0].uid}",
        "name": "${user.displayName}",
        "email": "${user.email}",
      };
      _getSocialLogin(pData);

      // Use the user object for further operations or navigate to a new screen.
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  /// ----------------------- Get Social Login Api Response ------------------------ ///

  _getSocialLogin(var userData) async {
    try {
      var jsonObject = {
        "socialId": userData['sId'],
       // "name": userData['name'],
       // "email": userData['email'],
        "device_type": deviceType,
        "device_token": deviceToken,
        "role" : "Provider"
      };
      var jsonParam = json.encode(jsonObject);
      HttpService.postJson(BaseUrl.socialLogin, jsonParam).then((response) {

          Map<String, dynamic> responseJson = json.decode(response.body);
          isLoading(false);
          //if (responseJson['status']) {
          if (response.statusCode == 200) {
            String token = responseJson['data']['accessToken'];
            debugPrint(responseJson.toString());
            SharedPreference.putString(AppConstants.loginToken, token);

            // debugPrint(responseJson['data']);
             if(responseJson['data']['isProfile'] == "1"){

                SharedPreference.putBool(AppConstants.isLogin, true);
                Get.offAll(() => const HomeScreen());

              }else{
               Get.to(()=> SignUpScreen(),arguments: ['2']);
             }

          } else {
            if (response.statusCode == 404 || response.statusCode == 403) {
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
    } on Exception catch (_, e) {
      debugPrint('$e');
    }
  }


  _registrationResponse1() async {
    try {
      isLoading(true);
      var jsonObject = {
      //  "email": emailController.text,
      //  "password": passwordController.text,
       // "device_type": deviceType,
       // "device_token": deviceToken,
      };
      var jsonParam = json.encode(jsonObject);
      HttpService.postJson(BaseUrl.login, jsonParam).then((response) {
       // setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          // Loader.hide();
          isLoading(false);
          //if (responseJson['status']) {
          debugPrint(response.statusCode);
          if (response.statusCode == 200) {
            String token = responseJson['data']['accessToken'];
            debugPrint(responseJson.toString());
            SharedPreference.putString(AppConstants.loginToken, token);
            SharedPreference.putBool(AppConstants.isLogin, true);
            debugPrint(responseJson['data']);

            Get.to(() => const DocumentVerification());
           // Get.offAll(() => const HomeScreen());

          } else {
            if (response.statusCode == 404 || response.statusCode == 403) {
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
     // });
    } on Exception catch (_, e) {
      debugPrint('$e');
    }
  }



}