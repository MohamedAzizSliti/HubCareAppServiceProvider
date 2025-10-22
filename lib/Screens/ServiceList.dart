
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Screens/AddService.dart';
import 'package:hubcare_service_provider/Screens/ServiceDetails.dart';

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/SharedPreference.dart';
import '../Widgets/button_widget.dart';

class ServiceList extends StatefulWidget {
  const ServiceList({super.key});

  @override
  State<ServiceList> createState() => _ServiceListState();
}

class _ServiceListState extends State<ServiceList> {
  TextStyle smallText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w500, color: AppColors.blackColor);
  TextStyle editText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w600, color: AppColors.blackColor);
  List<dynamic> servicesList = [];
  var userId = "";
  bool isLoading = true;
  var token = "";

  @override
  void initState() {
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        getProfile();
      });
    });
    // SharedPreference.getString(AppConstants.userId).then((value) {
    //   setState(() {
    //     userId = value;
    //     if(userId.isNotEmpty){
    //       getServiceUsedList();
    //     }else{
    //       getProfile();
    //     }
    //
    //   });
    // });
    super.initState();
  }

  getProfile() {
    var url = BaseUrl.getProfile;
    HttpService.getDataWithHeader(url, token).then((response) {
      setState(() {
        // ignore: avoid_print
        debugPrint(response.body.toString());
        Map<String, dynamic> responseJson = json.decode(response.body);
        isLoading = false;
        if (responseJson['status'] == true) {
          userId = responseJson['user']['id'].toString();
          getServiceUsedList();

        } else {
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


  getServiceUsedList() {
    var url = BaseUrl.getProviderServices;
    HttpService.getData("${url}/${userId}").then((response) {
      setState(() {
        // ignore: avoid_print
        debugPrint('home getServicesUsed: '+response.body.toString());
        Map<String, dynamic> responseJson = json.decode(response.body);

        if (responseJson['status']) {
          servicesList = responseJson['data']['services'] as List;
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

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:  AppBar(
        backgroundColor: Colors.transparent, // Make AppBar transparent
        elevation: 0, // Optional: Remove shadow
        title: Row(
          children: [
            InkWell(
                onTap: () {
                  Get.back();
                },
                child: SvgPicture.asset('assets/backArrow.svg',height: 28,)),
            const SizedBox(
              width: 5,
            ),
            Text(
              'Service Management',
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
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.only(left: 17, right: 17),
        child: Column(
          children: [
            SizedBox(height: 7,),
            Row(
              children: [
                Text(
                  'All Services',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor),
                ),
                SizedBox(width: 7,),
                Container(width: 1,height: 15,
                color: AppColors.grayColor66.withOpacity(.4),),
                SizedBox(width: 7,),
                Text(
                  '${servicesList.length}',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor),
                ),

                Expanded(child: SizedBox()),
                SizedBox(
                    width: 140,
                    height: 39,
                    child: ButtonWidget(icon:Icons.add ,text: 'Add New Service', onPressed: (){
                      Get.to(()=> AddService())?.then((onValue){
                        getServiceUsedList();
                      });
                    })

                )
              ],
            ),
            SizedBox(height: 7,),
            isLoading
                ? Expanded(child: const Center(child: CircularProgressIndicator()))
                : servicesList.isEmpty
                ? Expanded(child: Center(child: const Text("No bookings found."))):
            buildService()
          ],
        ),
      )),
    );
  }

  Widget buildService() =>
      Expanded(
        child: ListView.builder(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            itemCount: servicesList.length,
            itemBuilder: (BuildContext context, int index) {
              final services = servicesList[index];
              final imageUrl = "${BaseUrl.imageUrl}${services['serviceImages'][0] ?? ""}";
              return Container(
                margin: const EdgeInsets.only(top: 7,left: 1,right: 1),
                child: InkWell(
                  onTap: () {
                    Get.to(()=> ServiceDetails(serviceId: services['id'],))?.then((value){
                      if(value!=null){
                        getServiceUsedList();
                      }
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 2,right: 2),
                    child: Column(children: [
                      const SizedBox(height: 15,),
                      Row(
                        //crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            // Image radius
                            child: Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                              height: 60,
                              width: 60,
                            ),

                          ),
                          const SizedBox(width: 7,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                services['serviceName'] ?? 'Home Cleaning',
                                style: TextStyle(
                                    fontSize: 13.0,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.fontColors),
                              ),
                              Text(
                                'QR ${services['servicePrice']}',
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.fontColors),
                              ),
                            ],
                          ),

                        ],
                      ),


                    ],),
                  ),
                ),
              );
            }),
      );
}
