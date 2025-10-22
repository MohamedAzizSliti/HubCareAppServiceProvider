import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';

import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/ConnectivityUtil.dart';
import '../Constants/HttpService.dart';


class ResetPassword extends StatefulWidget {
  const ResetPassword({Key? key}) : super(key: key);

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  TextStyle editText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w600, color: AppColors.blackColor);

  TextStyle hintText = TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
      color: AppColors.fontGrayColors);

  TextStyle basicText = TextStyle(
      fontSize: 17.0, fontWeight: FontWeight.w700, color: AppColors.blackColor);

  TextStyle smallText = TextStyle(
      fontSize: 13.0,
      fontWeight: FontWeight.w500,
      color: AppColors.fontColors);

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool _isVisible = false;
  bool _isVisible1 = false;
  bool _enableBtn = false;
  bool isLoading = false;
  var resetId = "";

  void updateStatus() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  void updateStatus1() {
    setState(() {
      _isVisible1 = !_isVisible1;
    });
  }
  dynamic argumentData = Get.arguments;

  @override
  void initState() {
    super.initState();
    resetId = argumentData[0];
  }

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
                    padding: const EdgeInsets.fromLTRB(15, 10, 15, 2),
                    child: Form(
                        key: formKey,
                        onChanged: () => setState(() =>
                            _enableBtn = formKey.currentState!.validate()),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              const SizedBox(
                                height: 15,
                              ),
                              Text(
                                'Set New Password',
                                style: basicText,
                              ),
                              const SizedBox(
                                height: 17,
                              ),
                              Text(
                                'Please create a new password to secure your account and continue using our service.',
                                textAlign: TextAlign.start,
                                style: smallText,
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Text(
                                'New Password',
                                style: editText,
                              ),
                              const SizedBox(
                                height: 7,
                              ),

                              TextFormField(
                                controller: newPasswordController,
                                style: editText,
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: _isVisible ? false : true,
                                decoration: InputDecoration(
                                  hintText: 'Enter password',
                                  hintStyle: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.fontFieldGrayColors),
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
                                  suffixIcon: IconButton(
                                    onPressed: () => updateStatus(),
                                    icon: Icon(_isVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off),
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() {});
                                },
                                validator: _validatePassword
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Text(
                                'Confirm Password',
                                style: editText,
                              ),
                              const SizedBox(
                                height: 7,
                              ),
                              TextFormField(
                                controller: confirmPasswordController,
                                style: editText,
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: _isVisible1 ? false : true,
                                decoration: InputDecoration(
                                  hintText: 'Enter confirm Password',
                                  hintStyle: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.fontFieldGrayColors),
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
                                  suffixIcon: IconButton(
                                    onPressed: () => updateStatus1(),
                                    icon: Icon(_isVisible1
                                        ? Icons.visibility
                                        : Icons.visibility_off),
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() {});
                                },
                                validator: _validatePassword
                              ),
                              const SizedBox(
                                height: 55,
                              ),
                              buildLoginView()
                            ]))))),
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
              /*if (_enableBtn) {
                setState(() {
                  if(newPasswordController.text == confirmPasswordController.text) {
                    _checkConnectivity();
                  }else {
                    Fluttertoast.showToast(
                        msg: "New password & Confirm password are not match",
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        timeInSecForIosWeb: 1,
                        backgroundColor: AppColors.themeColor,
                        textColor: Colors.black,
                        fontSize: 16.0);
                  }
                });
              }else{
                formKey.currentState!.validate();
              }*/
            },
            child: const Text('Set password', style: TextStyle(color: Colors.white)),
          ),
        ),
      );

  /// ----------------------- Get Reset Password Api Response ------------------------ ///

  _getResponse() async {
    try {
      var data = {
        "reset_id":resetId,
        "password":newPasswordController.text,
      };
      var jsonParam = json.encode(data);
      debugPrint(jsonParam);
      HttpService.postJson(BaseUrl.resetPassword, jsonParam).then((response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          // Loader.hide();
          isLoading = false;
          if (response.statusCode == 200) {
            debugPrint(responseJson.toString());
            Get.back();
          } else {
            if (response.statusCode == 403) {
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

  /// ------------ Check Internet Connection -------------- ///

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

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    return null;
  }
}
