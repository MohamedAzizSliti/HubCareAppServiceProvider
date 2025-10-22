import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:hubcare_service_provider/Screens/AddStaff.dart';
import 'package:hubcare_service_provider/Screens/StaffDetail.dart';
import 'package:hubcare_service_provider/Widgets/button_widget.dart';

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/InputField.dart';
import '../Constants/SharedPreference.dart';

class StaffList extends StatefulWidget {
  const StaffList({super.key});

  @override
  State<StaffList> createState() => _StaffListState();
}

class _StaffListState extends State<StaffList> {
  TextEditingController searchController = TextEditingController();

  var staffList = [];
  var token = "";
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        isLoading = true;
        getAllStaffs();
      });
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            InkWell(
              onTap: () {
                Get.back();
              },
              child: SvgPicture.asset('assets/backArrow.svg', height: 28),
            ),
            const SizedBox(width: 5),
            Text(
              'Staffs',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w600,
                color: AppColors.blackColor,
              ),
            ),
            const Spacer(),
            SizedBox(
              width: 100,
              height: 35,
              child: ButtonWidget(
                icon: Icons.add,
                text: 'Add Staff',
                onPressed: () {
                  Get.to(() => AddStaff(), arguments: ["1"])
                      ?.whenComplete(() => getAllStaffs());
                },
              ),
            )
          ],
        ),
        automaticallyImplyLeading: false,
      ),
      body: isLoading
          ? Center(
        child: CircularProgressIndicator(
          color: AppColors.themeColor,
        ),
      )
          : Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17),
        child: Column(
          children: [
            const SizedBox(height: 7),
            TextFormField(
              controller: searchController,
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
                color: AppColors.blackColor,
              ),
              decoration: InputField().inputDecoration(
                'Search',
                AppColors.whiteColor,
                AppColors.blackColor.withOpacity(.5),
              ),
              onChanged: (value) {
                if (value.length > 2 || value.isEmpty) {
                  getAllStaffs();
                }
              },
            ),
            const SizedBox(height: 7),
            buildService(),
          ],
        ),
      ),
    );
  }

  Widget buildService() {
    if (staffList.isEmpty) {
      return Expanded(
        child: Center(
          child: Text(
            'No staff available',
            style: TextStyle(color: AppColors.fontColors, fontSize: 16),
          ),
        ),
      );
    }

    return Expanded(
      child: ListView.builder(
        itemCount: staffList.length,
        itemBuilder: (BuildContext context, int index) {
          final staffs = staffList[index];
          final imageUrl = '${BaseUrl.imageUrl}${staffs['profile_image']}';

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 7, horizontal: 1),
            child: InkWell(
              onTap: () {
                Get.to(() => StaffDetail(), arguments: [staffList[index]])
                    ?.whenComplete(() => getAllStaffs());
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Column(
                  children: [
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        SizedBox(
                          width: 45,
                          height: 45,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(27),
                            child: Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                              height: 45,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.person, size: 45);
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            staffs['name'] ?? "Unknown",
                            style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: AppColors.fontColors,
                            ),
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void getAllStaffs() {
    var url = "${BaseUrl.getAllStaff}search=${searchController.text}";
    debugPrint('GET Staffs URL: $url');

    HttpService.getDataWithHeader(url, token).then((response) {
      setState(() {
        debugPrint('API Response: ${response.body}');
        Map<String, dynamic> responseJson = json.decode(response.body);
        isLoading = false;

        if (responseJson['status'] == true) {
          var data = responseJson['data'];
          if (data != null && data is List && data.isNotEmpty) {
            staffList.clear();
            staffList = data;
          } else {
            staffList = [];
            Fluttertoast.showToast(msg: "No staff found");
          }
        } else {
          staffList = [];
          setState(() {
            isLoading = false;
          });
          Fluttertoast.showToast(
            msg: responseJson['message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.themeColor,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        }
      });
    }).catchError((error) {
      setState(() {
        isLoading = false;
      });
      Fluttertoast.showToast(msg: "Error: $error");
    });
  }
}
