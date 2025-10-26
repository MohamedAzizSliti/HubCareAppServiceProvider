import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Widgets/button_widget.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/HttpService.dart';
import '../Constants/InputField.dart';
import '../Constants/SharedPreference.dart';

class AddService extends StatefulWidget {
  const AddService({super.key});

  @override
  State<AddService> createState() => _AddServiceState();
}

class _AddServiceState extends State<AddService> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController serviceNameController = TextEditingController();

  File _pickedImage = File("");
  File _pickedImage2 = File("");
  File _pickedImage3 = File("");
  int isTap = 0;

  String? selectedSubCategory;
  List<dynamic> subCategoryList = [];
  bool isLoading = false;
  String token = "";
  String providerCategoryId = "";

  TextStyle get smallText => TextStyle(
      fontSize: 13.0,
      fontWeight: FontWeight.w500,
      color: AppColors.fontColors);

  @override
  void initState() {
    super.initState();
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
      });
    });
    SharedPreference.getString(AppConstants.categoryId).then((value) {
      setState(() {
        print('CATEGORY ID-> '+ value.toString());
        providerCategoryId = value;
        getSubCategoryLists(providerCategoryId);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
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
                const SizedBox(width: 5),
                Text(
                  'Add New Service',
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
              padding: const EdgeInsets.symmetric(horizontal: 17),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionTitle('Upload Pictures'),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(child: buildImagePicker(1, _pickedImage)),
                          const SizedBox(width: 7),
                          Expanded(child: buildImagePicker(2, _pickedImage2)),
                          const SizedBox(width: 7),
                          Expanded(child: buildImagePicker(3, _pickedImage3)),
                        ],
                      ),
                      const SizedBox(height: 15),
                      sectionTitle('Service Sub Category'),
                      const SizedBox(height: 7),
                      DropdownButtonFormField<String>(
                        value: selectedSubCategory,
                        hint: Text('Select Sub Category',
                            style: TextStyle(
                                fontSize: 14,
                                color:
                                AppColors.blackColor.withOpacity(0.5))),
                        decoration: dropdownDecoration(),
                        onChanged: (newValue) {
                          setState(() {
                            selectedSubCategory = newValue;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please select a category';
                          }
                          return null;
                        },
                        items: subCategoryList
                            .map<DropdownMenuItem<String>>((value) {
                          return DropdownMenuItem<String>(
                            value: value['id'].toString(),
                            child: Text(value['subCategoryName'].toString()),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 15),
                      sectionTitle('Service Name'),
                      const SizedBox(height: 7),
                      TextFormField(
                        controller: serviceNameController,
                        keyboardType: TextInputType.text,
                        style: smallText,
                        decoration: InputField().inputDecoration(
                            'Service name',
                            AppColors.whiteColor,
                            AppColors.blackColor.withOpacity(0.5)),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter service name';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 15),
                      sectionTitle('Set Price'),
                      const SizedBox(height: 7),
                      TextFormField(
                        controller: priceController,
                        keyboardType: TextInputType.number,
                        style: smallText,
                        decoration: InputField().inputDecoration(
                            'eg QR 100',
                            AppColors.whiteColor,
                            AppColors.blackColor.withOpacity(0.5)),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter price';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      sectionTitle('Description'),
                      const SizedBox(height: 7),
                      TextFormField(
                        controller: descriptionController,
                        keyboardType: TextInputType.text,
                        maxLines: 4,
                        style: smallText,
                        decoration: InputField().inputDecoration(
                            'Write here',
                            AppColors.whiteColor,
                            AppColors.blackColor.withOpacity(0.5)),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please write something';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 35),
                      ButtonWidget(
                        text: 'Save',
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              isLoading = true;
                            });
                            addService();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (isLoading)
          Center(
            child: CircularProgressIndicator(color: AppColors.themeColor),
          ),
      ],
    );
  }

  Widget sectionTitle(String title) {
    return Text(title,
        style: TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w600,
            color: AppColors.blackColor));
  }

  InputDecoration dropdownDecoration() {
    return InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide:
        BorderSide(color: AppColors.blackColor.withOpacity(0.5), width: 1),
        borderRadius: BorderRadius.circular(7),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide:
        BorderSide(color: AppColors.blackColor.withOpacity(0.5), width: 1),
        borderRadius: BorderRadius.circular(7),
      ),
      filled: true,
      fillColor: AppColors.whiteColor,
      contentPadding: const EdgeInsets.all(7),
    );
  }

  Widget buildImagePicker(int index, File imageFile) {
    return InkWell(
      onTap: () {
        setState(() {
          isTap = index;
        });
        _showChoiceDialog(context);
      },
      child: imageFile.path.isEmpty
          ? SvgPicture.asset('assets/addImage.svg', height: 100)
          : SizedBox(
        height: 100,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(imageFile, fit: BoxFit.cover, height: 100),
        ),
      ),
    );
  }

  getSubCategoryLists(providerCategoryId) {
    var url = BaseUrl.getSubCategories;
    HttpService.getData("$url/$providerCategoryId").then((response) {
      setState(() {
        // ignore: avoid_print
        debugPrint('getSubCategoryLists: '+response.body.toString());
        Map<String, dynamic> responseJson = json.decode(response.body);

        if (responseJson['status']) {
          subCategoryList = responseJson['data']['subCategories'] as List;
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

  Future<void> _showChoiceDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('choose_option'.tr(),
            style: TextStyle(color: AppColors.themeColor)),
        content: SingleChildScrollView(
          child: ListBody(
            children: [
              _dialogOption('gallery'.tr(), Icons.account_box, _openGallery),
              const Divider(),
              _dialogOption('camera'.tr(), Icons.camera, _openCamera),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dialogOption(String text, IconData icon, Function(BuildContext) onTap) {
    return ListTile(
      onTap: () => onTap(context),
      title: Text(text),
      leading: Icon(icon, color: AppColors.themeColor),
    );
  }

  void _openGallery(BuildContext context) async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      _cropImage(pickedFile.path);
    }
    Navigator.pop(context);
  }

  void _openCamera(BuildContext context) async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      _cropImage(pickedFile.path);
    }
    Navigator.pop(context);
  }

  void _cropImage(String filePath) async {
    final croppedImage = await ImageCropper().cropImage(
      sourcePath: filePath,
      maxWidth: 1080,
      maxHeight: 1080,
    );
    if (croppedImage != null) {
      setState(() {
        final croppedFile = File(croppedImage.path);
        if (isTap == 1) _pickedImage = croppedFile;
        if (isTap == 2) _pickedImage2 = croppedFile;
        if (isTap == 3) _pickedImage3 = croppedFile;
      });
    }
  }
  void addService() async {
    var url = Uri.parse("${BaseUrl.createService}$selectedSubCategory");
    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({
      "Accept": "application/json",
      'Authorization': 'Bearer $token',
    });

    request.fields['serviceName'] = serviceNameController.text.trim(); // You need to add serviceName field!
    request.fields['serviceDescription'] = descriptionController.text.trim();
    request.fields['servicePrice'] = priceController.text.trim();

    // Attach all images under same key: serviceImages
    await attachImage(request, 'serviceImages', _pickedImage);
    await attachImage(request, 'serviceImages', _pickedImage2);
    await attachImage(request, 'serviceImages', _pickedImage3);

    try {
      var response = await request.send();
      var responseString = await response.stream.bytesToString();
      final responseJson = jsonDecode(responseString);

      setState(() {
        isLoading = false;
      });

      if (response.statusCode == 201 && responseJson["status"] == true) {
        Fluttertoast.showToast(msg: responseJson["message"]);
        Get.back();
      } else {
        Fluttertoast.showToast(msg: responseJson["message"] ?? 'Error');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      Fluttertoast.showToast(msg: 'Something went wrong');
    }
  }

  Future<void> attachImage(http.MultipartRequest request, String field, File image) async {
    if (image.path.isNotEmpty) {
      final mimeType = lookupMimeType(image.path);
      final multipartFile = await http.MultipartFile.fromPath(
        field,
        image.path,
        contentType: MediaType.parse(mimeType!),
      );
      request.files.add(multipartFile);
    }
  }

}
