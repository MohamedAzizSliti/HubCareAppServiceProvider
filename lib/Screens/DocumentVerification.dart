import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:hubcare_service_provider/Constants/ConstImage.dart';
import 'package:hubcare_service_provider/Widgets/button_widget.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../Constants/AppConstants.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/SharedPreference.dart';
import '../Controller/RegisterationController.dart';

class DocumentVerification extends StatefulWidget {
  const DocumentVerification({super.key});

  @override
  State<DocumentVerification> createState() => _DocumentVerificationState();
}

class _DocumentVerificationState extends State<DocumentVerification> {
  RegisterationController registrationController = Get.put(RegisterationController());
  File _pickedImage1 = File("");
  File _pickedImage11 = File("");
  File _pickedImage12 = File("");
  File _pickedImage13 = File("");
  File _pickedImage14 = File("");
  File _pickedImage15 = File("");
  PickedFile? imageFile;
  int isTap = 0;

  var getArgument = Get.arguments;
  @override
  void initState() {
    super.initState();
    registrationController.userFields = getArgument[0];
    if (getArgument[1] == "2") {
      SharedPreference.getString(AppConstants.loginToken).then((value) {
        setState(() {
          registrationController.token = value;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: SvgPicture.asset(
                      'assets/backArrow.svg',
                      height: 28,
                    )),
                const SizedBox(width: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Document Verification',
                      style: TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackColor),
                    ),
                    Text(
                      'Upload Identity. submit all related documents',
                      style: TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                          color: AppColors.fontLiteColors),
                    ),
                  ],
                ),
              ],
            ),
            automaticallyImplyLeading: false,
          ),
          body: Obx(
                () => registrationController.isLoading.value
                ? Center(
              child: CircularProgressIndicator(
                color: AppColors.themeColor,
              ),
            )
                : SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 17, right: 17),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      /// QID
                      InkWell(
                        onTap: () {
                          setState(() {
                            isTap = 1;
                            _showChoiceDialog(context);
                          });
                        },
                        child: Row(
                          children: [
                            ConstImage().buildSvgImage('upload.svg', 60),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Qatar ID (QID)',
                                    style: TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor),
                                  ),
                                  Text(
                                    "Front or back of QID card",
                                    style: TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.fontLiteColors),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 20),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      if (_pickedImage11.path.isNotEmpty)
                        _buildPreview(_pickedImage11, 11),

                      const SizedBox(height: 13),

                      /// Supporting Docs
                      InkWell(
                        onTap: () {
                          setState(() {
                            isTap = 2;
                            _showChoiceDialog(context);
                          });
                        },
                        child: Row(
                          children: [
                            ConstImage().buildSvgImage('upload.svg', 60),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Supporting Documents',
                                    style: TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor),
                                  ),
                                  Text(
                                    "Trade license, certifications etc.",
                                    style: TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.fontLiteColors),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 20),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      if (_pickedImage12.path.isNotEmpty)
                        _buildPreview(_pickedImage12, 12),

                      const SizedBox(height: 13),

                      /// CR
                      InkWell(
                        onTap: () {
                          setState(() {
                            isTap = 3;
                            _showChoiceDialog(context);
                          });
                        },
                        child: Row(
                          children: [
                            ConstImage().buildSvgImage('upload.svg', 60),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Commercial Registration (CR)',
                                    style: TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor),
                                  ),
                                  Text(
                                    "Upload CR certificate",
                                    style: TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.fontLiteColors),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 20),
                          ],
                        ),
                      ),
                      const SizedBox(height: 7),
                      if (_pickedImage13.path.isNotEmpty)
                        _buildPreview(_pickedImage13, 13),

                      const SizedBox(height: 13),

                      /// Trade License
                      InkWell(
                        onTap: () {
                          setState(() {
                            isTap = 4;
                            _showChoiceDialog(context);
                          });
                        },
                        child: Row(
                          children: [
                            ConstImage().buildSvgImage('upload.svg', 60),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Trade License',
                                    style: TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor),
                                  ),
                                  Text(
                                    "Upload valid trade license",
                                    style: TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.fontLiteColors),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 20),
                          ],
                        ),
                      ),
                      const SizedBox(height: 7),
                      if (_pickedImage14.path.isNotEmpty)
                        _buildPreview(_pickedImage14, 14),

                      const SizedBox(height: 13),

                      /// Establishment Card
                      InkWell(
                        onTap: () {
                          setState(() {
                            isTap = 5;
                            _showChoiceDialog(context);
                          });
                        },
                        child: Row(
                          children: [
                            ConstImage().buildSvgImage('upload.svg', 60),
                            const SizedBox(width: 7),
                            Expanded (
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Establishment Card',
                                    style: TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor),
                                  ),
                                  Text(
                                    "Upload establishment card",
                                    style: TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.fontLiteColors),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 20),
                          ],
                        ),
                      ),
                      const SizedBox(height: 7),
                      if (_pickedImage15.path.isNotEmpty)
                        _buildPreview(_pickedImage15, 15),

                      const SizedBox(height: 130),
                      Text(
                        "Please upload clear and legible copies of your documents. Once submitted, our team will review them and notify you of the status.",
                        style: TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w600,
                            color: AppColors.fontLiteColors),
                      ),
                      const SizedBox(height: 15),
                      ButtonWidget(
                          text: 'Submit',
                          onPressed: () {
                            if (_pickedImage11.path.isEmpty) {
                              _showToast('please add image of Qatar ID');
                            } /*else if (_pickedImage12.path.isEmpty) {
                              _showToast('please add image of Supporting Documents');
                            }*/ else if (_pickedImage13.path.isEmpty) {
                              _showToast('please add image of CR');
                            } else if (_pickedImage14.path.isEmpty) {
                              _showToast('please add image of Trade License');
                            } else if (_pickedImage15.path.isEmpty) {
                              _showToast('please add image of Establishment Card');
                            } else {
                              registrationController.image1 = _pickedImage11.path;
                              registrationController.image2 = _pickedImage12.path;
                              registrationController.image3 = _pickedImage13.path;
                              registrationController.image4 = _pickedImage14.path;
                              registrationController.image5 = _pickedImage15.path;
                              if (getArgument[1] == "1") {
                                registrationController.registrationResponse();
                              } else {
                                registrationController.updateResponse();
                              }
                            }
                          })
                    ],
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildPreview(File imageFile, int index) {
    return Stack(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.only(top: 7),
          padding: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.inputColor, width: 1),
            color: Colors.grey.withOpacity(.2),
            borderRadius: const BorderRadius.all(Radius.circular(7)),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            child: Image.file(
              imageFile,
              height: 100,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
            right: 7,
            top: 12,
            child: InkWell(
              onTap: () {
                setState(() {
                  if (index == 11) _pickedImage11 = File("");
                  if (index == 12) _pickedImage12 = File("");
                  if (index == 13) _pickedImage13 = File("");
                  if (index == 14) _pickedImage14 = File("");
                  if (index == 15) _pickedImage15 = File("");
                });
              },
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.cancel, color: Colors.grey),
              ),
            ))
      ],
    );
  }

  void _showToast(String message) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColors.themeColor,
        textColor: Colors.black,
        fontSize: 16.0);
  }

  void _openGallery(BuildContext context) async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    setState(() {
      try {
        _pickedImage1 = File(pickedFile!.path);
        _cropImage(_pickedImage1.path);
      } catch (err) {}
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
        _pickedImage1 = File(pickedFile!.path);
        _cropImage(_pickedImage1.path);
      } catch (err) {}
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
                  Divider(height: 1, color: AppColors.themeColor),
                  ListTile(
                    onTap: () {
                      _openGallery(context);
                    },
                    title: Text('gallery'.tr()),
                    leading: Icon(Icons.account_box, color: AppColors.themeColor),
                  ),
                  Divider(height: 1, color: AppColors.themeColor),
                  ListTile(
                    onTap: () {
                      _openCamera(context);
                    },
                    title: Text('camera'.tr()),
                    leading: Icon(Icons.camera, color: AppColors.themeColor),
                  ),
                ],
              ),
            ),
          );
        });
  }

  _cropImage(filePath) async {
    CroppedFile? croppedImage =
    await ImageCropper().cropImage(sourcePath: filePath, maxWidth: 1080, maxHeight: 1080);
    if (croppedImage != null) {
      setState(() {
        final _path = croppedImage.path;
        if (isTap == 1) _pickedImage11 = File(_path);
        if (isTap == 2) _pickedImage12 = File(_path);
        if (isTap == 3) _pickedImage13 = File(_path);
        if (isTap == 4) _pickedImage14 = File(_path);
        if (isTap == 5) _pickedImage15 = File(_path);
      });
    }
  }
}
