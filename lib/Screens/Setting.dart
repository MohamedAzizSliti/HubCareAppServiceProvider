import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Screens/ChangePassword.dart';
import 'package:hubcare_service_provider/Screens/HelpSupport.dart';
import 'package:hubcare_service_provider/Screens/LoginScreen.dart';
import 'package:hubcare_service_provider/Screens/ProfileScreen.dart';
import 'package:hubcare_service_provider/Screens/ServiceList.dart';
import 'package:hubcare_service_provider/Screens/StaffList.dart';
import 'package:hubcare_service_provider/Screens/privacy_policy.dart';

import '../Constants/AppConstants.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/SharedPreference.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                'Settings',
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
        body: SafeArea(
            child: Padding(
                padding: EdgeInsets.only(left: 15.0, right: 15.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16),
                      InkWell(
                        onTap: () {
                          Get.to(() => ProfileScreen());
                        },
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/profile_s.svg'),
                              SizedBox(width: 7),
                              Text(
                                'Account Management',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      InkWell(
                        onTap: () {
                          Get.to(() => ChangePassword());
                        },
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/ch_password.svg'),
                              SizedBox(width: 7),
                              Text(
                                'Change Password',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 12),

                      InkWell(
                        onTap: () {
                          // Get.to(()=> ProfileScreen());
                        },
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/my_order.svg'),
                              SizedBox(width: 7),
                              Text(
                                'My Orders',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      InkWell(
                        onTap: () {
                          Get.to(() => ServiceList());
                        },
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/service_manage.svg'),
                              SizedBox(width: 7),
                              Text(
                                'Service Management',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      InkWell(
                        onTap: () {
                          Get.to(() => StaffList());
                        },
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/staff_manage.svg'),
                              SizedBox(width: 7),
                              Text(
                                'Staff Management',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 12),
                      Visibility(
                        visible: false,
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/location.svg'),
                              SizedBox(width: 7),
                              Text(
                                'Manage address',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),
                      //  SizedBox(height: 16),
                      InkWell(
                        onTap: () {
                          Get.to(() => HelpSupport());
                        },
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/help_support.svg'),
                              SizedBox(width: 7),
                              Text(
                                'Help & Support',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 12),
                      InkWell(
                        onTap: (){
                          Get.to(() => PrivacyPolicyScreen());
                        },
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/privacy_policy.svg'),
                              SizedBox(width: 7),
                              Text(
                                'Privacy policy',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      InkWell(
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return Dialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  //this right here
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: AppColors.inputCornerColor,
                                      ),
                                      color: AppColors.whiteColor,
                                      shape: BoxShape.rectangle,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(20.0)),
                                    ),
                                    width: MediaQuery.of(context).size.width,
                                    height: 240,
                                    child: Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            "assets/Logout_g.svg",
                                            height: 50,
                                            width: 50,
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.all(20.0),
                                            child: Text(
                                              'Are you sure you want to Logout?',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black,
                                                  fontFamily: 'Roboto'),
                                            ),
                                          ),
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              GestureDetector(
                                                onTap: () =>
                                                    {Navigator.pop(context)},
                                                child: Container(
                                                  height: 45,
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.25,
                                                  decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      border: Border.all(
                                                          width: 1,
                                                          color: AppColors
                                                              .grayColor99),
                                                      borderRadius:
                                                          const BorderRadius
                                                              .all(
                                                              Radius.circular(
                                                                  20.0))),
                                                  child: const Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 5.0, right: 5.0),
                                                    child: Center(
                                                      child: Text(
                                                        'Cancel',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 20,
                                              ),
                                              GestureDetector(
                                                onTap: () => {
                                                  SharedPreference.reset(),
                                                  SharedPreference.putString(
                                                      AppConstants.loginToken,
                                                      ""),
                                                  SharedPreference.putBool(
                                                      AppConstants.isLogin,
                                                      false),
                                                  Get.offAll(
                                                      () => const LoginScreen())
                                                },
                                                child: Card(
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20.0), //<-- SEE HERE
                                                  ),
                                                  color: AppColors.themeColor,
                                                  elevation: 1,
                                                  child: SizedBox(
                                                    height: 45,
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.25,
                                                    child: const Center(
                                                      child: Text(
                                                        'Confirm',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                        child: Container(
                          padding: EdgeInsets.fromLTRB(12, 17, 12, 17),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayLightColor.withOpacity(.9),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                              Radius.circular(12.0),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/logout.svg'),
                              SizedBox(width: 7),
                              Text(
                                'Logout',
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor),
                              ),
                              Expanded(child: SizedBox()),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.fontLiteColors,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                    ]))));
  }
}
