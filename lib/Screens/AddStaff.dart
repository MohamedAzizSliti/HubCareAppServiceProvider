import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/ConnectivityUtil.dart';
import '../Constants/HttpService.dart';
import '../Constants/InputField.dart';
import '../Constants/SharedPreference.dart';
import '../Widgets/button_widget.dart';

import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;

class AddStaff extends StatefulWidget {
  const AddStaff({super.key});

  @override
  State<AddStaff> createState() => _AddStaffState();
}

class _AddStaffState extends State<AddStaff> {
  TextStyle editText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w600, color: AppColors.blackColor);

  TextStyle hintText = TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
      color: AppColors.fontGrayColors);

  TextStyle basicText = TextStyle(
      fontSize: 17.0, fontWeight: FontWeight.w700, color: AppColors.blackColor);

  TextStyle smallText = TextStyle(
      fontSize: 13.0, fontWeight: FontWeight.w500, color: AppColors.fontColors);

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController companyController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  File _pickedImage1 = File("");
  File _pickedImage = File("");
  PickedFile? imageFile;
  var staffId = '';
  String profile = '';

  bool isLoading = false;
  var token = "";
  var getArgument = Get.arguments;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        if(getArgument[0]=="2"){
          staffId = getArgument[1];
          isLoading = true;
          _getStaffDetails();
        }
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
                  getArgument[0]=="2" ? 'Edit Staff': 'Add Staff',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor),
                ),
                Expanded(child: SizedBox()),

              ],
            ),

            automaticallyImplyLeading: false,
          ),
          body: SafeArea(
              child: Padding(
            padding: const EdgeInsets.only(left: 17, right: 17),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  InkWell(
                    onTap: () {
                      // _showChoiceDialog(context);
                    },
                    child: Center(
                      child: SizedBox(
                        width: 90,
                        height: 99,
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(55),
                              // Adjust the radius as needed
                              child: _pickedImage.path.isNotEmpty
                                  ? Image.file(
                                      _pickedImage,
                                      fit: BoxFit.cover,
                                      width: 90,
                                      height: 90,
                                    )
                                  : profile.isNotEmpty
                                      ? Image.network(
                                          profile,
                                          fit: BoxFit.cover,
                                          width: 90,
                                          height: 90,
                                        )
                                      : Image.asset(
                                          'assets/user.png',
                                          height: 90,
                                          width: 90,
                                        ),
                            ),
                            Positioned(
                                right: 1,
                                bottom: 1,
                                child: InkWell(
                                    onTap: () {
                                       _showChoiceDialog(context);
                                    },
                                    child: SvgPicture.asset('assets/add_pic.svg'))),
                          ],
                        ),
                      ),
                    ),
                  ),
                  buildFormView()
                ],
              ),
            ),
          )),
        ),
        if (isLoading)
        Center(
          child: CircularProgressIndicator(
            color: AppColors.themeColor,
          ),
        ),
      ],
    );
  }

  Widget buildFormView() => Form(
      key: formKey,
      onChanged: () => setState(() => formKey.currentState!.validate()),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(
              height: 20,
            ),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Staff Name',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor),
                  ),
                  TextSpan(
                    text: '',
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500,
                      color: AppColors.redColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 7,
            ),
            TextFormField(
              controller: nameController,
              style: smallText,
              keyboardType: TextInputType.name,
              // decoration: InputField().inputDecoration(
              //     'Enter your name',
              //     AppColors.whiteColor,
              //     AppColors.blackColor.withValues(alpha: .5)
              // ),
              validator: (value) {
                if (value!.length < 3) {
                  return 'name must be greater than 3 characters';
                } else {
                  return null;
                }
              },
            ),
            const SizedBox(
              height: 20,
            ),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Phone ',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor),
                  ),
                  TextSpan(
                    text: '',
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500,
                      color: AppColors.redColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 7,
            ),
            TextFormField(
              controller: phoneController,
              style: smallText,
              keyboardType: TextInputType.phone,
              // decoration: InputField().inputDecoration(
              //     'Enter phone number',
              //     AppColors.whiteColor,
              //     AppColors.blackColor.withValues(alpha: .5)
              // ),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'please enter phone number';
                } else {
                  return null;
                }
              },
            ),
            const SizedBox(
              height: 20,
            ),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Email ',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor),
                  ),
                  TextSpan(
                    text: '',
                    style: TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w500,
                      color: AppColors.redColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 7,
            ),
            TextFormField(
                controller: emailController,
                style: smallText,
                keyboardType: TextInputType.emailAddress,
                decoration: InputField().inputDecoration('Enter your mail id',
                    AppColors.whiteColor, AppColors.blackColor.withOpacity(.5)),
                validator: _validateEmail),
            const SizedBox(
              height: 40,
            ),
            ButtonWidget(
                text: 'Save',
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    if (phoneController.text.isNotEmpty) {
                      _checkConnectivity();
                    } else {
                      Fluttertoast.showToast(
                          msg: 'Please enter mobile number',
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: AppColors.themeColor,
                          textColor: Colors.white,
                          fontSize: 15.0);
                    }
                  }
                }),
            const SizedBox(
              height: 18,
            ),
          ]));

  /// --------- Pick Image --------- ///

  void _openGallery(BuildContext context) async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );

    setState(() {
      try {
        // imageFile = pickedFile;
        _pickedImage1 = File(pickedFile!.path);
        _cropImage(_pickedImage1.path);
      } catch (err) {
        //debugPrint(err.runtimeType);
      }
    });

    Navigator.pop(context);
  }

  void _openCamera(BuildContext context) async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    setState(() {
      try {
        // imageFile = pickedFile!;
        _pickedImage1 = File(pickedFile!.path);
        _cropImage(_pickedImage1.path);
      } catch (err) {
        debugPrint(err.runtimeType.toString());
      }
    });
    Navigator.pop(context);
  }

  Future<void> _showChoiceDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'choose_option'.tr(),
              style: TextStyle(color: AppColors.themeColor),
            ),
            content: SingleChildScrollView(
              child: ListBody(
                children: [
                  Divider(
                    height: 1,
                    color: AppColors.themeColor,
                  ),
                  ListTile(
                    onTap: () {
                      _openGallery(context);
                    },
                    title: Text('gallery'.tr()),
                    leading: Icon(
                      Icons.account_box,
                      color: AppColors.themeColor,
                    ),
                  ),
                  Divider(
                    height: 1,
                    color: AppColors.themeColor,
                  ),
                  ListTile(
                    onTap: () {
                      _openCamera(context);
                    },
                    title: Text('camera'.tr()),
                    leading: Icon(
                      Icons.camera,
                      color: AppColors.themeColor,
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  /// Crop Image
  _cropImage(filePath) async {
    CroppedFile? croppedImage = await ImageCropper().cropImage(
      sourcePath: filePath,
      maxWidth: 1080,
      maxHeight: 1080,
    );
    if (croppedImage != null) {
      setState(() {
        final _pickedImage1 = croppedImage.path;
        _pickedImage = File(_pickedImage1);
        debugPrint(croppedImage.path);
      });
    }
  }

  /// ----------- add Staffs ------------- ///

  addStaffs() async {
    var url = Uri.parse(BaseUrl.addStaff);
    Map<String, String> headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer $token'
    };

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll(headers);
    request.fields['name'] = nameController.text.trim();
    request.fields['email'] = emailController.text.trim();
    request.fields['phone'] = phoneController.text.trim();

    if (_pickedImage.path.isNotEmpty) {
      final mimeType = lookupMimeType(_pickedImage.path);
      final multipartFile = await http.MultipartFile.fromPath(
        'profile_image',
        _pickedImage.path,
        contentType: MediaType.parse(mimeType!),
      );
      request.files.add(multipartFile);
    }

    try {
      var response = await request.send();
      var responseString = await response.stream.bytesToString();
      debugPrint("response.statusCode =  ${response.statusCode}");
      debugPrint("response.statusCode =  ${responseString}");

        debugPrint("response123$responseString");
        Map<String, dynamic> resposne1 = jsonDecode(responseString);

        if (resposne1["status"] == true) {
          setState(() {
            isLoading = false;
          });
          Get.back();
          debugPrint(resposne1.toString());
          Fluttertoast.showToast(
              msg: resposne1["message"],
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              timeInSecForIosWeb: 1,
              textColor: Colors.white,
              fontSize: 16.0);

          debugPrint(resposne1["message"]);
        } else {
          setState(() {
            isLoading = false;
          });
          Fluttertoast.showToast(
              msg: resposne1["message"],
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              timeInSecForIosWeb: 1,
              textColor: Colors.white,
              fontSize: 16.0);
        }

    } catch (e) {
      // Handle the exception and debugPrint the error message
      debugPrint('Error updating profile.11');
      debugPrint('Exception: $e');
      setState(() {
        isLoading = false;
      });
    }
  }


/// ----------- update Staffs ------------- ///

  updateStaffs() async {
    var url = Uri.parse("${BaseUrl.updateStaff}/$staffId");
    Map<String, String> headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer $token'
    };

    var request = http.MultipartRequest('PUT', url);
    request.headers.addAll(headers);
    request.fields['name'] = nameController.text.trim();
    request.fields['email'] = emailController.text.trim();
    request.fields['phone'] = phoneController.text.trim();

    if (_pickedImage.path.isNotEmpty) {
      final mimeType = lookupMimeType(_pickedImage.path);
      final multipartFile = await http.MultipartFile.fromPath(
        'profile_image',
        _pickedImage.path,
        contentType: MediaType.parse(mimeType!),
      );
      request.files.add(multipartFile);
    }

    try {
      var response = await request.send();
      var responseString = await response.stream.bytesToString();
      debugPrint("response.statusCode =  ${response.statusCode}");
      debugPrint("response.statusCode =  ${responseString}");

      if (response.statusCode == 200) {
        debugPrint("response123$responseString");
        Map<String, dynamic> resposne1 = jsonDecode(responseString);

        if (resposne1["status"] == true) {
          setState(() {
            isLoading = false;
          });
          Get.back();
          debugPrint(resposne1.toString());
          Fluttertoast.showToast(
              msg: resposne1["message"],
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              timeInSecForIosWeb: 1,
              textColor: Colors.white,
              fontSize: 16.0);

          debugPrint(resposne1["message"]);
        } else {
          setState(() {
            isLoading = false;
          });
          Fluttertoast.showToast(
              msg: resposne1["message"],
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              timeInSecForIosWeb: 1,
              textColor: Colors.white,
              fontSize: 16.0);
        }
      } else {
        Fluttertoast.showToast(
            msg: "Server error ${response.statusCode}",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            textColor: Colors.white,
            fontSize: 16.0);
        debugPrint('Error updating profile.${response.statusCode}');
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      // Handle the exception and debugPrint the error message
      debugPrint('Error updating profile.11');
      debugPrint('Exception: $e');
      setState(() {
        isLoading = false;
      });
    }
  }



  String? _validateEmail(String? value) {
    const pattern = r'^[^@\s]+@[^@\s]+\.[^@\s]+$';
    final regExp = RegExp(pattern);

    if (value == null || value.isEmpty) {
      return 'Please enter an email';
    } else if (!regExp.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  /// ------------ Check Internet Connection -------------- ///

  Future<void> _checkConnectivity() async {
    bool isConnected = await ConnectivityUtil.checkConnectivity(context);
    setState(() {
      if (isConnected) {
        setState(() {
          isLoading = true;
        });
        if(getArgument[0] == "1") {
          addStaffs();
        }else{
          updateStaffs();
        }
      }
    });
  }



  /// ----------------------- get Staff details Api Response ------------------------ ///

  _getStaffDetails() async {
    try {
      var url = "${BaseUrl.getStaffDetail}/$staffId";
      HttpService.getDataWithHeader(url,token).then((response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          isLoading = false;
            if(responseJson['status']) {
             var staffDetails = responseJson['data'];
             nameController.text = staffDetails['name'];
             phoneController.text = staffDetails['phone'];
             emailController.text = staffDetails['email'];
             profile = staffDetails['profile_image']??"";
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


}
