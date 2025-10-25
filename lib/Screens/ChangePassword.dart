import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/ConnectivityUtil.dart';
import '../Constants/ConstImage.dart';
import '../Constants/HttpService.dart';
import '../Constants/SharedPreference.dart';


class ChangePassword extends StatefulWidget {
  const ChangePassword({Key? key}) : super(key: key);

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  TextStyle basicText = TextStyle(
      fontSize: 22.0, fontWeight: FontWeight.w700, color: AppColors.blackColor);

  TextStyle smallText = TextStyle(
      fontSize: 13.0,
      fontWeight: FontWeight.w500,
      color: AppColors.fontGrayColors);

  TextStyle editText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w600, color: AppColors.blackColor);

  TextStyle hintText = TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
      color: AppColors.fontGrayColors);

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool _isVisible = false;
  bool _isVisible1 = false;
  bool _isVisible2 = false;
  bool _enableBtn = false;
  bool isLoading = false;
  String token ="";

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
  void updateStatus2() {
    setState(() {
      _isVisible2 = !_isVisible2;
    });
  }

  @override
  void initState() {
    super.initState();
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        debugPrint('token : $token');

      });
    });

  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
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
                        onChanged: () => setState(
                            () => _enableBtn = formKey.currentState!.validate()),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 32,
                              ),

                              Text(
                                'Change Password',
                                style: TextStyle(
                                    fontSize: 22.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.fontColors),
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Text(
                                'Old Password',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.fontColors),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              TextFormField(
                                controller: oldPasswordController,
                                style: editText,
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: _isVisible ? false : true,
                                maxLines: 1,
                                decoration: InputDecoration(
                                  hintText: 'Enter old password',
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
                                        color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  filled: true,
                                  fillColor: AppColors.whiteColor,
                                  contentPadding: const EdgeInsets.all(7),
                                  suffixIcon: IconButton(
                                    onPressed: () => updateStatus(),
                                    icon: Icon(
                                        _isVisible ? Icons.visibility : Icons.visibility_off),
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() {
                                  });
                                },
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter old password.';
                                  }else{
                                    return _validatePassword(value);
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Text(
                                'New Password',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.fontColors),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              TextFormField(
                                controller: newPasswordController,
                                style: editText,
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: _isVisible1 ? false : true,
                                maxLines: 1,
                                decoration: InputDecoration(
                                  hintText: 'Enter new password',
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
                                        color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  filled: true,
                                  fillColor: AppColors.whiteColor,
                                  contentPadding: const EdgeInsets.all(7),
                                  suffixIcon: IconButton(
                                    onPressed: () => updateStatus1(),
                                    icon: Icon(
                                        _isVisible1 ? Icons.visibility : Icons.visibility_off),
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() {
                                  });
                                },
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter new password.';
                                  }else{
                                    return _validatePassword(value);
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Text(
                                'Confirm Password',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.fontColors),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              TextFormField(
                                controller: confirmPasswordController,
                                style: editText,
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: _isVisible2 ? false : true,
                                maxLines: 1,
                                decoration: InputDecoration(
                                  hintText: 'Re-enter new password',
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
                                        color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  filled: true,
                                  fillColor: AppColors.whiteColor,
                                  contentPadding: const EdgeInsets.all(7),
                                  suffixIcon: IconButton(
                                    onPressed: () => updateStatus2(),
                                    icon: Icon(
                                        _isVisible2 ? Icons.visibility : Icons.visibility_off),
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() {

                                  });
                                },
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please Re-enter new password.';
                                  }else{
                                    return _validatePassword(value);
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(
                                height: 65,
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
                : AppColors.themeColor.withOpacity(.5)),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ))),
        onPressed: () {
          if (_enableBtn) {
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
          }
        },
        child:
        const Text('Change Password', style: TextStyle(color: Colors.black)),
      ),
    ),
  );

  /// ----------------------- Get Change Password Api Response ------------------------ ///

  _getResponse() async {
    try {
      var data = {
        "currentPassword": oldPasswordController.text,
        "newPassword": newPasswordController.text,
      };
      var jsonParam = json.encode(data);
      HttpService.putJsonWithHeader(BaseUrl.changePassword, jsonParam,"Bearer $token").then((response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          // Loader.hide();
          isLoading = false;
          if (response.statusCode == 200) {
            debugPrint(responseJson.toString());
            Fluttertoast.showToast(
                msg: responseJson['message'],
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                timeInSecForIosWeb: 1,
                backgroundColor: AppColors.themeColor,
                textColor: Colors.black,
                fontSize: 16.0);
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
