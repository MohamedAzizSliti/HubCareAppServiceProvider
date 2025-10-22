import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/SharedPreference.dart';
import '../Widgets/button_widget.dart';
import 'AssignWorker.dart';

class OrderDetail extends StatefulWidget {
  String bookingId;
   OrderDetail({super.key,required this.bookingId});

  @override
  State<OrderDetail> createState() => _OrderDetailState();
}

class _OrderDetailState extends State<OrderDetail> {
  bool isLoading = true;
  var token = "";
  dynamic orderDetails;
  List<dynamic> workerAssign = [];

  @override
  void initState() {
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        fetchBookingDetails(widget.bookingId);
      });
    });

    super.initState();
  }

  fetchBookingDetails(bookingId) {
    var url = BaseUrl.getBookingsDetails;
    HttpService.getDataWithHeader("$url$bookingId",token).then((response) {
      setState(() {
        Map<String, dynamic> responseJson = json.decode(response.body);
        if (responseJson['status'] == true) {
          var data = responseJson['data'];
          setState(() {
            isLoading = false;
            orderDetails = data;
            workerAssign = data['assignedWorkers'];
            setState(() {});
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

  Future<void> approveBooking(String bookingId) async {
    var url = BaseUrl.putApproveBookings; // your base endpoint
    try {
      final response = await HttpService.putWithHeader(
        "$url/$bookingId",
        {},   // If no body is required, send empty JSON
        token,
      );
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
          fetchBookingDetails(widget.bookingId);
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
          fetchBookingDetails(widget.bookingId);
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


  String formatCustomDate(String isoDateString) {
    // Parse the ISO string into DateTime (in UTC)
    DateTime dateTime = DateTime.parse(isoDateString).toLocal();
    // Define format parts
    String dayName = DateFormat('EEE').format(dateTime); // Mon, Tue...
    String day = DateFormat('dd').format(dateTime); // 01, 02...
    String month = DateFormat('MMM').format(dateTime); // Jan, Feb...
    String time = DateFormat('hh:mm a').format(dateTime); // 10:10 AM
    // Combine into desired output
    return '$dayName, $day $month at $time';
  }


  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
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
              'Order Detail',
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
        ) :orderDetails!=null ?
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 15,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(7),
                    // Image radius
                    child: Image.network(
                      orderDetails['service']['serviceImages']!=null ?
                      "${BaseUrl.imageUrl}${orderDetails['service']['serviceImages'][0]}" :"",
                      fit: BoxFit.cover,
                      height: 65,
                        width: 65,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            'assets/catImg.png',
                            fit: BoxFit.cover,
                            height: 65,
                          );
                        }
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
                              '#5152dd',
                              style: TextStyle(
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.blueColor),
                            ),
                            Expanded(child: SizedBox()),
                            Text(
                                orderDetails['bookingStatus'] ?? "",
                              style: TextStyle(
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.themeColor),
                            ),
                          ],
                        ),
                        Text(
                          orderDetails['service']['serviceName'] ?? '',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                              color: AppColors.fontColors),
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: AppColors.themeColor,
                              size: 18,
                            ),
                            Text(
                              orderDetails['location']!=null ?
                              orderDetails['location']['address']  :
                              '6391 Elgin St. Celina, Delaware 10299',
                              style: TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.fontLiteColors),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 7,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
            orderDetails['approved'] == false &&
              orderDetails['bookingStatus'] != "COMPLETED" &&
              orderDetails['bookingStatus'] != "CANCELLED" ?
             Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 2 - 30,
                    height: 40,
                    child: TextButton(
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                              AppColors.redLightColor),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ))),
                      onPressed: () {
                        cancelBooking(orderDetails['id']);
                      },
                      child: const Text('Decline',
                          style: TextStyle(color: Colors.red)),
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 2 - 30,
                    height: 40,
                    child: TextButton(
                      style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(AppColors.themeColor),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ))),
                      onPressed: () {
                        approveBooking(orderDetails['id']);
                      },
                      child: const Text('Accept Request',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ):Container(),

              workerAssign.isEmpty &&
                  orderDetails['approved'] == true &&
                  orderDetails['bookingStatus'] != "COMPLETED" &&
                  orderDetails['bookingStatus'] != "CANCELLED" ?
              ButtonWidget(
                  text: 'Assign Worker', onPressed: () {
                Get.to(() => AssignWorker(bookingId: orderDetails['id'],));
              }):Container(),
              const SizedBox(
                height: 15,
              ),
              Container(
                color: AppColors.inputColor.withOpacity(
                  .8,
                ),
                height: 12,
                width: MediaQuery.of(context).size.width - 10,
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(37),
                    // Image radius
                    child:
                    Image.network(
                        orderDetails['user']!=null ?
                        "${BaseUrl.imageUrl}${orderDetails['user']['profile_image']}" :"",
                        fit: BoxFit.cover,
                        height: 65,
                        width: 65,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            'assets/catImg.png',
                            fit: BoxFit.cover,
                            height: 65,
                          );
                        }
                    )
                  ),
                  const SizedBox(
                    width: 7,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Customer'.toUpperCase(),
                          style: TextStyle(
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                              color: AppColors.themeColor),
                        ),
                        Row(
                          children: [
                            Text(
                              orderDetails['user']['name'] ??  '',
                              style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.fontColors),
                            ),
                            Expanded(child: SizedBox(width: 2)),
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
                              orderDetails['user']['phone'] ?? 'NA',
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
                                orderDetails['user']['email'] ?? 'NA',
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
              const SizedBox(
                height: 15,
              ),
              Container(
                color: AppColors.inputColor.withOpacity(
                  .8,
                ),
                height: 12,
                width: MediaQuery.of(context).size.width - 10,
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                'Service scheduled on',
                style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: AppColors.fontColors),
              ),
              const SizedBox(
                height: 7,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding:
                        EdgeInsets.only(left: 9, right: 9, top: 7, bottom: 7),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.fontLiteColors.withOpacity(0.1),
                      ),
                      color: AppColors.grayLightColor.withOpacity(0.5),
                      shape: BoxShape.rectangle,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(8.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Date',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: AppColors.grayColor66),
                        ),
                        Text(
                          orderDetails['serviceDate'] ?? "",
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blackColor),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        EdgeInsets.only(left: 9, right: 9, top: 7, bottom: 7),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.fontLiteColors.withOpacity(0.1),
                      ),
                      color: AppColors.grayLightColor.withOpacity(0.5),
                      shape: BoxShape.rectangle,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(8.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Time \n(Start from)',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: AppColors.grayColor66),
                        ),
                        Text(
                          orderDetails['startTime'] ?? "",
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blackColor),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        EdgeInsets.only(left: 9, right: 9, top: 7, bottom: 7),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.themeColor.withOpacity(0.1),
                      ),
                      color: AppColors.themeColor.withOpacity(0.2),
                      shape: BoxShape.rectangle,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(8.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Number of \nWorker',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: AppColors.themeColor),
                        ),
                        Text(
                            orderDetails['numberOfWorker'].toString() ?? "",
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: AppColors.themeColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              workerAssign.isNotEmpty ?
              GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: workerAssign.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:
                          (orientation == Orientation.portrait) ? 2 : 2,
                      childAspectRatio: 3.5),
                  itemBuilder: (BuildContext context, int index) {
                    var worker = workerAssign[index];
                    return Container(
                      margin: const EdgeInsets.only(top: 5,left: 2,right: 5),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.fontLiteColors.withOpacity(0.1),
                        ),
                        color: AppColors.whiteColor,
                        shape: BoxShape.rectangle,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(47.0),
                        ),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            // Image radius
                            child:
                            Image.network(
                                worker['worker']!=null ?
                                "${BaseUrl.imageUrl}${worker['worker']['profile_image']}" :"",
                                fit: BoxFit.cover,
                                height: 42,
                                width: 42,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    'assets/catImg.png',
                                    fit: BoxFit.cover,
                                    height: 42,
                                  );
                                }
                            )
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            worker['worker']['name'] ?? "",
                            style: TextStyle(
                                fontSize: 13.0,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackColor),
                          ),
                        ],
                      ),
                    );
                  }):Container(),
              const SizedBox(
                height: 15,
              ),
              Container(
                color: AppColors.inputColor.withOpacity(
                  .8,
                ),
                height: 12,
                width: MediaQuery.of(context).size.width - 10,
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  Text(
                    'Booked on',
                    style: TextStyle(
                        fontSize: 13.0,
                        fontWeight: FontWeight.w500,
                        color: AppColors.fontLiteColors),
                  ),
                  Expanded(child: SizedBox()),
                  Text(
                    formatCustomDate(orderDetails['createdAt']),
                    style: TextStyle(
                        fontSize: 13.0,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackColor),
                  ),
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                color: AppColors.inputColor.withOpacity(.8,),
                height: 12,
                width: MediaQuery.of(context).size.width - 10,
              ),
              const SizedBox(
                height: 15,
              ),
              orderDetails['bookingStatus'] == "COMPLETED" ||
                  orderDetails['bookingStatus'] == "CANCELLED" ?
             Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               mainAxisAlignment: MainAxisAlignment.start,
               children: [
                 Text(
                   'Payment summary',
                   style: TextStyle(
                       fontSize: 15.0,
                       fontWeight: FontWeight.w600,
                       color: AppColors.fontColors),
                 ),
                 const SizedBox(
                   height: 10,
                 ),
                 Row(
                   children: [
                     Text(
                       'Service Charge',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.w500,
                           color: AppColors.fontColors),
                     ),
                     Expanded(child: SizedBox()),
                     Text(
                       'QR ${orderDetails['amount']}/hr',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.w500,
                           color: AppColors.fontColors),
                     ),
                   ],
                 ),
                 const SizedBox(
                   height: 7,
                 ),
                 Row(
                   children: [
                     Text(
                       'Number of Worker',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.w500,
                           color: AppColors.fontColors),
                     ),
                     Expanded(child: SizedBox()),
                     Text(
                       '${orderDetails['numberOfWorker']}',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.w500,
                           color: AppColors.fontColors),
                     ),
                   ],
                 ),
                 const SizedBox(
                   height: 7,
                 ),
                 Row(
                   children: [
                     Text(
                       'Total hours',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.w500,
                           color: AppColors.fontColors),
                     ),
                     Expanded(child: SizedBox()),
                     Text(
                       '${orderDetails['workHours']} hr',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.w500,
                           color: AppColors.fontColors),
                     ),
                   ],
                 ),
                 const SizedBox(
                   height: 7,
                 ),
                 Row(
                   children: [
                     Text(
                       'Taxes & fee',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.w500,
                           color: AppColors.fontColors),
                     ),
                     Expanded(child: SizedBox()),
                     Text(
                       'QR ${orderDetails['taxesAndFees']}',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.w500,
                           color: AppColors.fontColors),
                     ),
                   ],
                 ),

                 const SizedBox(
                   height: 7,
                 ),
                 Row(
                   children: [
                     Text(
                       'Total',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.bold,
                           color: AppColors.fontColors),
                     ),
                     Expanded(child: SizedBox()),
                     Text(
                       'QR ${orderDetails['finalAmount']}',
                       style: TextStyle(
                           fontSize: 14.0,
                           fontWeight: FontWeight.bold,
                           color: AppColors.fontColors),
                     ),
                   ],
                 ),
                 const SizedBox(
                   height: 15,
                 ),
               ],
             ):Container()
            ],
          ),
        ):Container(),
      )),
    );
  }
}
