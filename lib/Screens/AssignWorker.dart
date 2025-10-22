//
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/route_manager.dart';
//
// import '../Constants/ColorCodes.dart';
// import '../Constants/InputField.dart';
// import '../Widgets/button_widget.dart';
//
// class AssignWorker extends StatefulWidget {
//   const AssignWorker({super.key});
//
//   @override
//   State<AssignWorker> createState() => _AssignWorkerState();
// }
//
// class _AssignWorkerState extends State<AssignWorker> {
//   TextStyle smallText = TextStyle(
//       fontSize: 14.0, fontWeight: FontWeight.w500, color: AppColors.blackColor);
//   TextStyle editText = TextStyle(
//       fontSize: 14.0, fontWeight: FontWeight.w600, color: AppColors.blackColor);
//
//   TextEditingController searchController = TextEditingController();
//
//   var argumentData = Get.arguments;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       appBar:  AppBar(
//         backgroundColor: Colors.transparent, // Make AppBar transparent
//         elevation: 0, // Optional: Remove shadow
//         title: Row(
//           children: [
//             InkWell(
//                 onTap: () {
//                   Get.back();
//                 },
//                 child: SvgPicture.asset('assets/backArrow.svg',height: 28,)),
//             const SizedBox(
//               width: 5,
//             ),
//             Text(
//               'Assign Worker',
//               textAlign: TextAlign.start,
//               style: TextStyle(
//                   fontSize: 15.0,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.blackColor),
//             ),
//
//           ],
//         ),
//
//         automaticallyImplyLeading: false,
//       ),
//       body: SafeArea(child: Padding(
//         padding: const EdgeInsets.only(left: 17, right: 17),
//         child: Column(
//           children: [
//             SizedBox(height: 7,),
//             TextFormField(
//               controller: searchController,
//               style: smallText,
//               decoration: InputField().inputDecoration(
//                   'Search',
//                   AppColors.whiteColor,
//                   AppColors.blackColor.withOpacity(.5)),
//
//             ),
//             SizedBox(height: 7,),
//             buildService()
//           ],
//         ),
//       )),
//     );
//   }
//
//   Widget buildService() =>
//       Expanded(
//         child: ListView.builder(
//             scrollDirection: Axis.vertical,
//             shrinkWrap: true,
//             itemCount: 7,//notification.length,
//             itemBuilder: (BuildContext context, int index) {
//               return Container(
//                 margin: const EdgeInsets.only(top: 7,left: 1,right: 1),
//                 child: InkWell(
//                   onTap: () {
//
//                   },
//                   child: Padding(
//                     padding: const EdgeInsets.only(left: 2,right: 2),
//                     child: Column(children: [
//                       const SizedBox(height: 15,),
//                       Row(
//                         //crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(27),
//                             // Image radius
//                             child: Image.asset(
//                               'assets/user.png',
//                               fit: BoxFit.cover,
//                               height: 45,
//                             ),
//
//                           ),
//                           const SizedBox(width: 7,),
//                           Text(
//                             'Savannah Nguyen',
//                             style: TextStyle(
//                                 fontSize: 14.0,
//                                 fontWeight: FontWeight.w500,
//                                 color: AppColors.fontColors),
//                           ),
//                           Expanded(child: SizedBox()),
//                           SizedBox(
//                               width: 100,
//                               height: 35,
//                               child: ButtonWidget(text: 'Assign', onPressed: (){
//
//                               })
//
//                           )
//                         ],
//                       ),
//
//
//                     ],),
//                   ),
//                 ),
//               );
//             }),
//       );
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/InputField.dart';
import '../Constants/SharedPreference.dart';
import '../Widgets/button_widget.dart';

class AssignWorker extends StatefulWidget {
  String bookingId;
   AssignWorker({super.key,required this.bookingId});

  @override
  State<AssignWorker> createState() => _AssignWorkerState();
}

class _AssignWorkerState extends State<AssignWorker> {
  TextStyle smallText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w500, color: AppColors.blackColor);

  TextEditingController searchController = TextEditingController();

  List<dynamic> workers = [];
  List<String> selectedWorkerIds = [];
  bool isLoading = true;
  var token = "";

  var argumentData = Get.arguments; // Get bookingId from argument

  @override
  void initState() {
    super.initState();
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        fetchWorkers();
      });
    });
  }

  Future<void> fetchWorkers() async {
    var url = BaseUrl.getAllWorkers;
    setState(() => isLoading = true);

    try {
      final response = await HttpService.getDataWithHeader(url, token);

      debugPrint('getAllWorkers API Response: ${response.body}');
      Map<String, dynamic> responseJson = json.decode(response.body);

      if (responseJson['status']) {
        setState(() {
          workers = responseJson['data'];
          isLoading = false;
        });
      } else {
        showToast(responseJson['message']);
        setState(() => isLoading = false);
      }
    } catch (e) {
      debugPrint("API error: $e");
      showToast("Something went wrong!");
      setState(() => isLoading = false);
    }
  }

  void showToast(String msg) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.themeColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }


  Future<void> assignSelectedWorkers() async {
    final url = '${BaseUrl.assignWorker}/${widget.bookingId}';
    final body = jsonEncode({
      'workerIds': selectedWorkerIds,
    });

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: body,
      );

      final responseJson = jsonDecode(response.body);
      if (responseJson['status']) {
        Fluttertoast.showToast(msg: "Workers assigned successfully!");
        Get.back(result: "value"); // go back after success
      } else {
        Fluttertoast.showToast(msg: responseJson['message']);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Error: $e');
    }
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
              onTap: () => Get.back(),
              child: SvgPicture.asset('assets/backArrow.svg', height: 28),
            ),
            const SizedBox(width: 5),
            Text(
              'Assign Worker',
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
          child: Column(
            children: [
              const SizedBox(height: 7),
              TextFormField(
                controller: searchController,
                style: smallText,
                decoration: InputField().inputDecoration(
                    'Search',
                    AppColors.whiteColor,
                    AppColors.blackColor.withOpacity(.5)),
              ),
              const SizedBox(height: 7),
              Expanded(child: buildService()),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ButtonWidget(
                    text: 'Assign Selected Workers',
                    onPressed: assignSelectedWorkers,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildService() {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }
    if (workers.isEmpty) {
      return Center(child: Text('No workers found'));
    }

    return ListView.builder(
      itemCount: workers.length,
      itemBuilder: (context, index) {
        final worker = workers[index];
        final workerId = worker['id'];
        final imageUrl = '${BaseUrl.imageUrl}${worker['profile_image']}';
        final isSelected = selectedWorkerIds.contains(workerId);

        return Container(
          margin: const EdgeInsets.only(top: 7, left: 1, right: 1),
          child: Padding(
            padding: const EdgeInsets.only(left: 2, right: 2),
            child: Column(
              children: [
                const SizedBox(height: 15),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(27),
                      child: Image.network(
                        imageUrl,
                        height: 45,
                        width: 45,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            'assets/user.png',
                            height: 45,
                            width: 45,
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        worker['name'] ?? 'Unknown',
                        style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500,
                            color: AppColors.fontColors),
                      ),
                    ),
                    SizedBox(
                      width: 100,
                      height: 35,
                      child: ButtonWidget(
                        text: isSelected ? 'Unassign' : 'Assign',
                        backgroundColor: isSelected
                            ? AppColors.grayColor66
                            : AppColors.themeColor,
                        onPressed: () {
                          setState(() {
                            if (isSelected) {
                              selectedWorkerIds.remove(workerId);
                            } else {
                              selectedWorkerIds.add(workerId);
                            }
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }


}
