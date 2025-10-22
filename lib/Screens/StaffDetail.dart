import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Screens/AddStaff.dart';

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/SharedPreference.dart';

class StaffDetail extends StatefulWidget {
  const StaffDetail({super.key});

  @override
  State<StaffDetail> createState() => _StaffDetailState();
}

class _StaffDetailState extends State<StaffDetail> {

  var getArgument = Get.arguments;
  var name ="";
  var email ="";
  var phone ="";
  var token ="";
  var staffDetails;
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    staffDetails = getArgument[0];
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        _getStaffDetails();
      });
    });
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
                    'Staff Detail',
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
                    padding: const EdgeInsets.only(left: 17, right: 17),
                    child: staffDetails!=null ? SingleChildScrollView(
                        child: Column(
                            children: [
                      const SizedBox(
                        height: 22,
                      ),
                          Container(
                            padding: EdgeInsets.only(left: 10,right: 10,top: 15,bottom: 15),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.fontLiteColors.withOpacity(0.1),
                              ),
                              color: AppColors.grayLightColor,
                              shape: BoxShape.rectangle,
                              borderRadius: const BorderRadius.all(
                                Radius.circular(12.0),
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 65,
                                  width: 65,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(37),
                                    // Image radius
                                    child: //notification[index]['sender']['profile_image'].isEmpty
                                    Image.network(
                                    '${BaseUrl.imageUrl}${staffDetails['profile_image']}',
                                     // staffDetails['profile_image']??"",
                                      fit: BoxFit.cover,
                                      height: 65,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            staffDetails['name'],
                                            style: TextStyle(
                                                fontSize: 14.0,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.fontColors),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 3),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Icon(
                                            Icons.phone,
                                            color: AppColors.fontLiteColors,
                                            size: 18,
                                          ),
                                          SizedBox(width: 2),
                                          Text(
                                            staffDetails['phone'],
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                                fontSize: 13.0,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.fontLiteColors),
                                          ),
                                          SizedBox(width: 7),
                                        ],
                                      ),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Icon(
                                            Icons.mail_outline,
                                            color: AppColors.fontLiteColors,
                                            size: 18,
                                          ),
                                          SizedBox(width: 2),
                                          Flexible(
                                            child: Text(
                                              staffDetails['email'],
                                              style: TextStyle(
                                                  fontSize: 13.0,
                                                  fontWeight: FontWeight.w500,
                                                  color: AppColors.fontLiteColors),
                                            ),
                                          ),
                                          SizedBox(width: 7),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(
                            height: 25,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [

                              SizedBox(
                                width: MediaQuery.of(context).size.width / 2 - 30,
                                height: 40,
                                child: TextButton.icon(
                                  style: ButtonStyle(
                                      backgroundColor: MaterialStateProperty.all(
                                          AppColors.redLightColor),
                                      shape:
                                      MaterialStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10.0),
                                          ))),
                                  onPressed: () {
                                    setState(() {
                                      isLoading = true;
                                    });
                                    _getResponse();
                                  },
                                  label: Icon(Icons.remove_circle_outline,color: AppColors.redColor,),
                                  icon: Text('Remove',
                                      style: TextStyle(color: Colors.red)),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width / 2 - 30,
                                height: 40,
                                child: TextButton.icon(
                                  style: ButtonStyle(
                                      backgroundColor:
                                      MaterialStateProperty.all(AppColors.grayLightColor),
                                      shape:
                                      MaterialStateProperty.all<RoundedRectangleBorder>(
                                          RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10.0),
                                          ))),
                                  onPressed: () {
                                    Get.to(()=> AddStaff(),arguments: ["2","${staffDetails['id']}"])!.whenComplete(()=>
                                        _getStaffDetails()
                                    );
                                  },
                                  icon: const Text('Edit Profile',
                                      style: TextStyle(color: Colors.black)),
                                  label: Icon(Icons.edit_outlined,color: AppColors.blackColor,size: 22,),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 15,
                          ),

                    ])):Container()))),
        if (isLoading)
          Center(
            child: CircularProgressIndicator(
              color: AppColors.themeColor,
            ),
          ),
      ],
    );
  }



  /// ----------------------- get Staff details Api Response ------------------------ ///

  _getStaffDetails() async {
    try {
      var url = "${BaseUrl.getStaffDetail}/${staffDetails['id']}";
      HttpService.getDataWithHeader(url,token).then((response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          isLoading = false;
            if(responseJson['status']) {
              staffDetails = responseJson['data'];
            }else{
              Fluttertoast.showToast(
                  msg: responseJson['message'],
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  timeInSecForIosWeb: 1,
                  backgroundColor: AppColors.themeColor,
                  textColor: Colors.black,
                  fontSize: 16.0);
          }
        });
      });
    } on Exception catch (_, e) {
      debugPrint('$e');
    }
  }


 /// ----------------------- Delete Staff Api Response ------------------------ ///

  _getResponse() async {
    try {
      var url = "${BaseUrl.deleteStaff}/${staffDetails['id']}";
      HttpService.deleteWithHeader(url,token).then((response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          isLoading = false;
          if (responseJson['status'] == true) {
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

}
