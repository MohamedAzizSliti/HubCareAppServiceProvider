import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Screens/AssignWorker.dart';
import 'package:hubcare_service_provider/Screens/Notifications.dart';
import 'package:hubcare_service_provider/Screens/OrderDetail.dart';
import 'package:hubcare_service_provider/Screens/Setting.dart';
import 'package:hubcare_service_provider/Widgets/button_widget.dart';

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/SharedPreference.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int isSelected = 1;
  var token = "";
  dynamic profileData;
  int selectedTab = 1;
  List bookingsList = [];
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        debugPrint('token : $token');
        getProfile();
        fetchBookings();
      });
    });
  }

  String getStatus(int tab) {
    switch (tab) {
      case 1:
        return 'ACTIVE';
      case 2:
        return 'REQUEST';
      case 3:
        return 'COMPLETED';
      case 4:
        return 'CANCELLED';
      default:
        return 'ACTIVE';
    }
  }

  void changeTab(int tab) {
    setState(() {
      selectedTab = tab;
    });
    fetchBookings();
  }

  Future<void> fetchBookings() async {
    setState(() => isLoading = true);
    String status = getStatus(selectedTab);

    var url = BaseUrl.getProviderBookings;
    try {
      final response = await HttpService.getDataWithHeader("${url}status=$status",token);

      debugPrint('Booking API Response: ${response.body}');
      Map<String, dynamic> responseJson = json.decode(response.body);

      if (responseJson['status']) {
        setState(() {
          bookingsList = responseJson['data']; // <- Use 'data' array
          isLoading = false;
        });
      } else {
        Fluttertoast.showToast(
          msg: responseJson['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.themeColor,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        setState(() => isLoading = false);
      }
    } catch (e) {
      debugPrint("API error: $e");
      Fluttertoast.showToast(
        msg: "Something went wrong!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.themeColor,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      setState(() => isLoading = false);
    }
  }

  Future<void> approveBooking(String bookingId) async {
    var url = BaseUrl.putApproveBookings; // your base endpoint
    try {
      final response = await HttpService.putWithHeader(
        "$url/$bookingId",
        {},   // If no body is required, send empty JSON
        token,
      );

      debugPrint('Approve Booking API Response: ${response.body}');
      Map<String, dynamic> responseJson = json.decode(response.body);

      if (responseJson['status'] == true) {
        setState(() {
          Fluttertoast.showToast(
            msg: responseJson['message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.themeColor,
            textColor: Colors.white,
            fontSize: 16.0,
          );
           selectedTab = 2;
          fetchBookings();
        });
      } else {
        Fluttertoast.showToast(
          msg: responseJson['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.themeColor,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error cancelling booking: $e");
    }
  }

  Future<void> cancelBooking(String bookingId) async {
    var url = BaseUrl.cancelBooking; // your base endpoint
    try {
      final response = await HttpService.postWithHeader(
        "$url/$bookingId",
        {},   // If no body is required, send empty JSON
        token,
      );

      debugPrint('Cancel Booking API Response: ${response.body}');
      Map<String, dynamic> responseJson = json.decode(response.body);

      if (responseJson['status'] == true) {
        setState(() {
          Fluttertoast.showToast(
            msg: responseJson['message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.themeColor,
            textColor: Colors.white,
            fontSize: 16.0,
          );
          selectedTab = 2;
          fetchBookings();
        });
      } else {
        Fluttertoast.showToast(
          msg: responseJson['message'],
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.themeColor,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Error cancelling booking: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 17, right: 17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 15,
                ),
                profileData != null ?
                Row(
                  children: [
                    SizedBox(
                      height: 50.0,
                      width: 50.0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.network(
                         // "https://images.unsplash.com/photo-1633332755192-727a05c4013d?q=80&w=1480&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                            "${BaseUrl.imageUrl}${profileData['profile_image'] }",
                          height: 50.0,
                          width: 50.0,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(Icons.account_circle, color: Colors.grey, size: 50),
                              );
                            }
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
                          Text(
                            'Hello,',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 13.0,
                                fontWeight: FontWeight.w600,
                                color: AppColors.themeColor),
                          ),
                          const SizedBox(
                            height: 2,
                          ),
                          Text(
                            profileData['name'] ?? "",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackColor),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => Notifications());
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.notifications_none, size: 25,),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => Setting());
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.settings, size: 25,),
                      ),
                    ),
                  ],
                ) : Container(),
                const SizedBox(
                  height: 15,
                ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     InkWell(
                //       onTap: () {
                //         setState(() {
                //           isSelected = 1;
                //         });
                //       },
                //       child: Padding(
                //         padding: const EdgeInsets.all(8.0),
                //         child: Text(
                //           "Active",
                //           textAlign: TextAlign.center,
                //           style: TextStyle(
                //               fontSize: 15.0,
                //               fontWeight: FontWeight.w600,
                //               color: isSelected == 1
                //                   ? AppColors.blackColor
                //                   : AppColors.fontLiteColors),
                //         ),
                //       ),
                //     ),
                //     InkWell(
                //       onTap: () {
                //         setState(() {
                //           isSelected = 2;
                //         });
                //       },
                //       child: Padding(
                //         padding: const EdgeInsets.all(8.0),
                //         child: Text(
                //           "Requests",
                //           textAlign: TextAlign.center,
                //           style: TextStyle(
                //               fontSize: 15.0,
                //               fontWeight: FontWeight.w600,
                //               color: isSelected == 2
                //                   ? AppColors.blackColor
                //                   : AppColors.fontLiteColors),
                //         ),
                //       ),
                //     ),
                //     InkWell(
                //       onTap: () {
                //         setState(() {
                //           isSelected = 3;
                //         });
                //       },
                //       child: Padding(
                //         padding: const EdgeInsets.all(8.0),
                //         child: Text(
                //           "Completed",
                //           textAlign: TextAlign.center,
                //           style: TextStyle(
                //               fontSize: 15.0,
                //               fontWeight: FontWeight.w600,
                //               color: isSelected == 3
                //                   ? AppColors.blackColor
                //                   : AppColors.fontLiteColors),
                //         ),
                //       ),
                //     ),
                //     InkWell(
                //       onTap: () {
                //         setState(() {
                //           isSelected = 4;
                //         });
                //       },
                //       child: Padding(
                //         padding: const EdgeInsets.all(8.0),
                //         child: Text(
                //           "Declined",
                //           textAlign: TextAlign.center,
                //           style: TextStyle(
                //               fontSize: 15.0,
                //               fontWeight: FontWeight.w600,
                //               color: isSelected == 4
                //                   ? AppColors.blackColor
                //                   : AppColors.fontLiteColors),
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                // const SizedBox(
                //   height: 5,
                // ),
                // Stack(
                //   children: [
                //     Divider(color: AppColors.fontLiteColors.withOpacity(.8),
                //       height: 1,),
                //     Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         //if(isSelected == 1)
                //         Container(color: isSelected == 1
                //             ? AppColors.blackColor
                //             : AppColors.fontLiteColors.withOpacity(.4),
                //           height: 2,
                //           width: MediaQuery
                //               .of(context)
                //               .size
                //               .width / 4 - 20,),
                //         //if(isSelected == 2)
                //         Container(color: isSelected == 2
                //             ? AppColors.blackColor
                //             : AppColors.fontLiteColors.withOpacity(.4),
                //           height: 2,
                //           width: MediaQuery
                //               .of(context)
                //               .size
                //               .width / 4 - 3,),
                //         //if(isSelected == 3)
                //         Container(color: isSelected == 3
                //             ? AppColors.blackColor
                //             : AppColors.fontLiteColors.withOpacity(.4),
                //           height: 2,
                //           width: MediaQuery
                //               .of(context)
                //               .size
                //               .width / 4 - 5,),
                //         //if(isSelected == 4)
                //         Container(color: isSelected == 4
                //             ? AppColors.blackColor
                //             : AppColors.fontLiteColors.withOpacity(.4),
                //           height: 2,
                //           width: MediaQuery
                //               .of(context)
                //               .size
                //               .width / 4 - 9,),
                //       ],
                //     )
                //   ],
                // ),
                // const SizedBox(
                //   height: 15,
                // ),
                // Text(
                //   isSelected == 1 ? 'Active Order' : isSelected == 2
                //       ? 'Order Requests'
                //       : isSelected == 3
                //       ? 'Completed Orders'
                //       : 'Cancelled Orders',
                //   style: TextStyle(
                //       fontSize: 14.0,
                //       fontWeight: FontWeight.w600,
                //       color: AppColors.blackColor),
                // ),
                // const SizedBox(
                //   height: 10,
                // ),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    buildTab('Active', 1),
                    buildTab('Requests', 2),
                    buildTab('Completed', 3),
                    buildTab('Declined', 4),
                  ],
                ),
                 Divider(color: Colors.grey.shade300, height: 1, thickness: 1)
              ],),
                isLoading
                    ? Expanded(child: const Center(child: CircularProgressIndicator()))
                    : bookingsList.isEmpty
                    ? const Expanded(child: Center(child: Text('No bookings')))
                    :
                buildOrder()
              ],),
          )),
    );
  }

  Widget buildTab(String title, int index) {
    return InkWell(
      onTap: () {
        setState(() {
          isSelected = index;
          changeTab(index);
        });

      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              color: isSelected == index ? Colors.black : Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 1,
            width: 50, // Width of underline
            color: isSelected == index ? Colors.black : Colors.transparent,
          ),
        ],
      ),
    );}

  Widget buildOrder() =>
      Expanded(
        child: ListView.builder(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            itemCount: bookingsList.length, //notification.length,
            itemBuilder: (BuildContext context, int index) {
              var  bookings = bookingsList[index];
              return Container(
                margin: const EdgeInsets.only(top: 4, left: 2, right: 2),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.fontLiteColors.withOpacity(0.1),
                  ),
                  color: AppColors.whiteColor,
                  shape: BoxShape.rectangle,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(8.0),
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    Get.to(() => OrderDetail(bookingId: bookings['id'],));
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12, right: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 15,),
                        Text(
                          '#5152dd',
                          style: TextStyle(
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                              color: isSelected == 4
                                  ? AppColors.redColor
                                  : AppColors.blueColor),
                        ), Row(
                          children: [
                            Text(
                              bookings['services'] ??'Sofa Cleaning',
                              style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackColor),
                            ),
                            Expanded(child: SizedBox()),
                            if(isSelected != 4)
                              Text(
                                'Amount',
                                style: TextStyle(
                                    fontSize: 13.0,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.fontLiteColors),
                              ),
                          ],
                        ), Row(
                          children: [
                            Text(
                              '${bookings['serviceDate']}',
                              style: TextStyle(
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.fontLiteColors),
                            ),
                            Expanded(child: SizedBox()),
                            if(isSelected != 4)
                              Text(
                                'QR ${ bookings['amount'].toString() ??""}',
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.fontColors),
                              ),
                            SizedBox(width: 1,),
                            if(isSelected != 4)
                              Text(
                                'PER HR.',
                                style: TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.themeColor),
                              ),
                          ],
                        ),

                        const SizedBox(height: 7,),
                        if(isSelected == 1)
                          Column(
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Service man:',
                                    style: TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.fontLiteColors),
                                  ),
                                  Expanded(child: SizedBox()),
                                  Text(
                                    'Mr. Kim john un',
                                    style: TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.blackColor),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5,),
                              Container(
                                padding:
                                EdgeInsets.only(left: 9,
                                    right: 9,
                                    top: 7,
                                    bottom: 7),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.grayLightColor.withOpacity(
                                        0.1),
                                  ),
                                  color: AppColors.grayLightColor.withOpacity(
                                      0.5),
                                  shape: BoxShape.rectangle,
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(8.0),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      'Service On',
                                      style: TextStyle(
                                          fontSize: 13.0,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.fontLiteColors),
                                    ),
                                    Expanded(child: SizedBox()),
                                    Text(
                                      'Tue, 24 Jan at 5:00 PM',
                                      style: TextStyle(
                                          fontSize: 13.0,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.blackColor),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 7,),
                              bookings['workerAssignStatus']!=null &&
                              bookings['workerAssignStatus']!= "ASSIGNED" ?
                              ButtonWidget(
                                  text: 'Assign Worker', onPressed: () {
                                Get.to(() => AssignWorker(bookingId: bookings['id'],))?.then((onValue){
                                  if(onValue!=null){
                                    fetchBookings();
                                  }

                                });
                              }):Container(),
                              const SizedBox(height: 7,),
                            ],
                          ),

                        if(isSelected == 2)
                          Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.location_on,
                                    color: AppColors.themeColor, size: 18,),
                                  Text(
                                    bookings['location']!=null ?
                                    '${bookings['location']['address']}' : "",
                                    style: TextStyle(
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.fontLiteColors),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 7,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceAround,
                                children: [
                                  SizedBox(
                                    width: MediaQuery
                                        .of(context)
                                        .size
                                        .width / 2 - 50,
                                    height: 40,
                                    child: TextButton(
                                      style: ButtonStyle(
                                          backgroundColor: MaterialStateProperty
                                              .all(AppColors.redLightColor),
                                          shape: MaterialStateProperty.all<
                                              RoundedRectangleBorder>(
                                              RoundedRectangleBorder(
                                                borderRadius: BorderRadius
                                                    .circular(12.0),
                                              ))),
                                      onPressed: () {
                                        cancelBooking(bookings['id']);
                                      },
                                      child: const Text('Decline',
                                          style: TextStyle(color: Colors.red)),
                                    ),
                                  ),

                                  SizedBox(
                                    width: MediaQuery
                                        .of(context)
                                        .size
                                        .width / 2 - 50,
                                    height: 40,
                                    child: TextButton(
                                      style: ButtonStyle(
                                          backgroundColor: MaterialStateProperty
                                              .all(AppColors.themeColor),
                                          shape: MaterialStateProperty.all<
                                              RoundedRectangleBorder>(
                                              RoundedRectangleBorder(
                                                borderRadius: BorderRadius
                                                    .circular(12.0),
                                              ))),
                                      onPressed: () {
                                        approveBooking(bookings['id']);
                                      },
                                      child: const Text('Accept Request',
                                          style: TextStyle(
                                              color: Colors.white)),
                                    ),
                                  ),
                                ],
                              ),

                            ],
                          ),

                        const SizedBox(height: 10,),
                      ],),
                  ),
                ),
              );
            }),
      );


  /// ----------- getProfile -----------///

  getProfile() {
    var url = BaseUrl.getProfile;
    HttpService.getDataWithHeader(url, token).then((response) {
      setState(() {
        // ignore: avoid_print
        Map<String, dynamic> responseJson = json.decode(response.body);

        if (responseJson['status']== true) {
          setState(() {
            profileData = responseJson['user'];
            String categoryId = responseJson['user']['categoryId'].toString();
            SharedPreference.putString(AppConstants.categoryId, categoryId);
          });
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
}