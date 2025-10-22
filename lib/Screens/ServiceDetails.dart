
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Screens/update_service.dart';

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/SharedPreference.dart';

class ServiceDetails extends StatefulWidget {
  String serviceId;
   ServiceDetails({super.key,required this.serviceId});

  @override
  State<ServiceDetails> createState() => _ServiceDetailsState();
}

class _ServiceDetailsState extends State<ServiceDetails> {

  bool switchValue = true;
  bool isLoading = true;
  dynamic serviceDetails ;
  var token= "";
  @override
  void initState() {
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
      });
    });
    getDetails();
    super.initState();
  }

  getDetails() {
    var url = BaseUrl.getServiceDetail;
    HttpService.getData("${url}/${widget.serviceId}").then((response) {
      setState(() {
        Map<String, dynamic> responseJson = json.decode(response.body);

        if (responseJson['status']) {
          serviceDetails = responseJson['data'];
          switchValue = serviceDetails['isPromocodeApplied'];
          setState(() {
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = false;
          });
          Fluttertoast.showToast(
              msg: responseJson['message'],
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              timeInSecForIosWeb: 1,
              backgroundColor: AppColors.themeColor,
              textColor: Colors.white,
              fontSize: 16.0);
        }
      });
    });
  }

  _deleteService() async {
    try {
      var url = "${BaseUrl.serviceDelete}/${serviceDetails['id']}";
      HttpService.deletePutWithHeader(url,token).then((response) {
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
            Get.back(result: "isDelete");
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

  Future<void> promoCodeOnOff(switchValue) async {
    try {
      dynamic data = {
        "applyPromo": switchValue.toString(),
      };
      HttpService.postWithHeader("${BaseUrl.promoCodeOnOff}${widget.serviceId}", data,token).then((response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          if (responseJson['status'] == true) {
            debugPrint(responseJson.toString());

          } else {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                'Service Detail',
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
                child:
                isLoading
                    ? Center(
                  child: CircularProgressIndicator(
                    color: AppColors.themeColor,
                  ),
                )
                    :
                serviceDetails!=null ?
                SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                            ClipRRect(
                              borderRadius: BorderRadius.circular(7),
                              // Image radius
                              child:
                              Image.network(
                                "${BaseUrl.imageUrl}${serviceDetails['serviceImages'][0]}",
                                fit: BoxFit.cover,
                                height: 65,
                                width: 65,
                                errorBuilder: (context, error, stackTrace) =>
                                    Image.asset(
                                  'assets/catImg.png',
                                  fit: BoxFit.cover,
                                  height: 65,
                                ),
                              )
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
                                        serviceDetails['serviceName'] ?? 'Home Cleaning',
                                        style: TextStyle(
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.fontColors),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5),

                                  Text(
                                    'QR ${serviceDetails['servicePrice']}',
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor),
                                  ),

                                  SizedBox(width: 7),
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
                            height: 45,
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
                                _deleteService();
                              },
                              label: Icon(Icons.delete_outline,color: AppColors.redColor,),
                              icon: Text('Delete Service',
                                  style: TextStyle(color: Colors.red)),
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width / 2 - 30,
                            height: 45,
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
                                Get.to(EditService(serviceId: serviceDetails['id'],))?.then((onValue){
                                  if(onValue!=null){
                                    getDetails();
                                  }
                                });

                              },
                              icon: const Text('Edit Profile',
                                  style: TextStyle(color: Colors.black)),
                              label: Icon(Icons.edit_outlined,color: AppColors.blackColor,size: 22,),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 25,
                      ),

                      Text('Description',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackColor)),
                      const SizedBox(
                        height: 7,
                      ),
                        Text(serviceDetails['serviceDescription'],
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                              color: AppColors.fontLiteColors)),

                          const SizedBox(
                            height: 25,
                          ),
                          Text(
                            'Enable or Disable Customer Access',
                            textAlign: TextAlign.start,
                            style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackColor),
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          Container(
                            padding: EdgeInsets.fromLTRB(12, 12, 5, 12),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.grayColor66.withOpacity(0.6),
                              ),
                              color: AppColors.whiteColor,
                              shape: BoxShape.rectangle,
                              borderRadius: const BorderRadius.all(
                                  Radius.circular(12.0)),
                            ),
                            child: Row(
                              children: [

                                Text(
                                  'Promo code',
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.blackColor),
                                ),

                                Expanded(
                                  child: const SizedBox(
                                    height: 15,
                                  ),
                                ),

                                Transform.scale(
                                  scale: 0.7,
                                  child: CupertinoSwitch(
                                    value: switchValue,
                                    onChanged: (value) {
                                      setState(() {
                                        switchValue = value;
                                        promoCodeOnOff(switchValue);
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(
                            height: 15,
                          ),

                    ])):Container())));
  }
}
