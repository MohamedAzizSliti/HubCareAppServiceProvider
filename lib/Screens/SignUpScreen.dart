import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:hubcare_service_provider/Screens/DocumentVerification.dart';
import 'package:hubcare_service_provider/Screens/LoginScreen.dart';
import 'package:hubcare_service_provider/Widgets/button_widget.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/ConnectivityUtil.dart';
import '../Constants/HttpService.dart';
import '../Constants/InputField.dart';
import '../Controller/RegisterationController.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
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
  RegisterationController registrationController =
      Get.put(RegisterationController());

  TextEditingController companyController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  String? fullPhoneNumber; // e.g. +97450123456
  String? countryCode;     // e.g. +974
  String? phoneNumber;     // e.g. 50123456

  bool _isVisible = false;
  bool _isVisible1 = false;
  bool _enableBtn = false;
  bool isLoading = false;
  var resetId = "";
  var categoriesId = "";
  String? selectedValue;

  final List<dynamic> listSelection = [];
  final List<dynamic> listSelectionId = [];
  String selectedCategoryId = "1";
  var categoryList = [
    // 'Home Cleaning'
    /*'Home Care',
    'A/C Clean',
    'Pets Care',
    'Car Care',
    'Electronics Care',
    'Cloth Care',
    'Pest Control',
    'Garden',
    'Hosting',
    'Events'*/
  ];

  void updateStatus() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  void updateStatus1() {
    setState(() {
      _isVisible1 = !_isVisible1;
    });
  }

  var getArgument = Get.arguments;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCategoryLists();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 35, 15, 5),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 35,
                      ),
                      Text(
                        getArgument[0] == "1" ? 'Sign up' : "Update Info",
                        style: basicText,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Create account as a Service Provider',
                        textAlign: TextAlign.center,
                        style: smallText,
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      buildFormView()
                    ]))));
  }

  Widget buildFormView() => Form(
      key: formKey,
      onChanged: () =>
          setState(() => _enableBtn = formKey.currentState!.validate()),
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
                    text: 'Company name ',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor),
                  ),
                  TextSpan(
                    text: '*',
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
              controller: companyController,
              style: smallText,
              decoration: InputField().inputDecoration('Enter company name',
                  AppColors.whiteColor, AppColors.blackColor.withOpacity(.5)),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'please enter company name';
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
                    text: 'Your Full Name ',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor),
                  ),
                  TextSpan(
                    text: '*',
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
              decoration: InputField().inputDecoration('Enter your name',
                  AppColors.whiteColor, AppColors.blackColor.withOpacity(.5)),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'please enter your name';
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
                    text: '*',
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
            IntlPhoneField(
              controller: phoneController,
              flagsButtonPadding: const EdgeInsets.all(4),
              dropdownIconPosition: IconPosition.trailing,
              decoration: InputDecoration(
                hintText: 'Phone number',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(
                    width: 0,
                    color: AppColors.blackColor.withOpacity(.5),
                    style: BorderStyle.none,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                  borderRadius: BorderRadius.circular(7.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                  borderRadius: BorderRadius.circular(7.0),
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(.2),
                counterText: "",
                contentPadding: const EdgeInsets.all(7),
              ),
              initialCountryCode: 'QA',
              validator: (value) {
                if (value == null || value.number.isEmpty) {
                  return 'Please enter a phone number';
                }
                /*if (!RegExp(r'^\d{10}$').hasMatch(value.number)) {
                  return 'Enter a valid phone number';
                }*/
                return null;
              },
              onChanged: (phone) {
                setState(() {
                  countryCode = phone.countryCode; // e.g. +974
                  phoneNumber = phone.number;       // e.g. 50123456
                  fullPhoneNumber = phone.completeNumber; // e.g. +97450123456
                });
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
                    text: '*',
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
              decoration: InputField().inputDecoration('Enter your mail id',
                  AppColors.whiteColor, AppColors.blackColor.withOpacity(.5)),
              validator: _validateEmail,
            ),
            const SizedBox(
              height: 20,
            ),
            if (getArgument[0] == "1")
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Password ',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackColor),
                        ),
                        TextSpan(
                          text: '*',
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
                    controller: passwordController,
                    keyboardType: TextInputType.visiblePassword,
                    decoration: InputDecoration(
                      hintText: 'Enter password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7),
                        borderSide: BorderSide(
                          width: 0,
                          color: AppColors.blackColor.withOpacity(.5),
                          style: BorderStyle.none,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: AppColors.blackColor.withOpacity(.5),
                            width: 1.0),
                        borderRadius: BorderRadius.circular(7.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: AppColors.blackColor.withOpacity(.5),
                            width: 1.0),
                        borderRadius: BorderRadius.circular(7.0),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(.2),
                      counterText: "",
                      contentPadding: const EdgeInsets.all(7),
                      suffixIcon: IconButton(
                        onPressed: () => updateStatus(),
                        icon: Icon(_isVisible
                            ? Icons.visibility
                            : Icons.visibility_off),
                      ),
                    ),
                    validator: _validatePassword,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Confirm Password ',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackColor),
                        ),
                        TextSpan(
                          text: '*',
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
                    controller: confirmPasswordController,
                    style: editText,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: _isVisible1 ? false : true,
                    decoration: InputDecoration(
                      hintText: 'Enter confirm Password',
                      hintStyle: TextStyle(
                          fontSize: 14,
                          color: AppColors.blackColor.withOpacity(.5)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7),
                        borderSide: BorderSide(
                          width: 0,
                          color: AppColors.blackColor.withOpacity(.5),
                          style: BorderStyle.none,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: AppColors.blackColor.withOpacity(.5),
                            width: 1.0),
                        borderRadius: BorderRadius.circular(7.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: AppColors.blackColor.withOpacity(.5),
                            width: 1.0),
                        borderRadius: BorderRadius.circular(7.0),
                      ),
                      filled: true,
                      fillColor: AppColors.whiteColor,
                      contentPadding: const EdgeInsets.all(7),
                      suffixIcon: IconButton(
                        onPressed: () => updateStatus1(),
                        icon: Icon(_isVisible1
                            ? Icons.visibility
                            : Icons.visibility_off),
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {});
                    },
                    validator: (value) {
                      debugPrint("${passwordController.text} == $value");
                      if (passwordController.text != value) {
                        return 'Password & Confirm password are not match';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Company Address ',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor),
                  ),
                  TextSpan(
                    text: '*',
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
              textAlignVertical: TextAlignVertical.top,
              controller: addressController,
              style: editText,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: '4517 Washington Ave. Manchester, Kentucky 39495',
                hintStyle: TextStyle(
                    fontSize: 14, color: AppColors.blackColor.withOpacity(.5)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(
                    width: 0,
                    color: AppColors.blackColor.withOpacity(.5),
                    style: BorderStyle.none,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                  borderRadius: BorderRadius.circular(7.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: AppColors.blackColor.withOpacity(.5), width: 1.0),
                  borderRadius: BorderRadius.circular(7.0),
                ),
                filled: true,
                fillColor: AppColors.whiteColor,
                contentPadding: const EdgeInsets.all(7),
                suffixIcon: Align(
                  alignment: Alignment.topCenter,
                  widthFactor: 1.0,
                  heightFactor: 2.0,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0, top: 10),
                    child: Icon(
                      Icons.pin_drop_outlined,
                      color: AppColors.redColor,
                    ),
                  ),
                ),
              ),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'please enter company address';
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
                    text: 'Select Service Category ',
                    style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackColor),
                  ),
                  TextSpan(
                    text: '*',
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
            // DropdownButtonFormField<String>(
            //   value: selectedValue,
            //   hint: Text('Select Category',
            //       style: TextStyle(
            //           fontSize: 14,
            //           color: AppColors.blackColor.withOpacity(.5))),
            //   decoration: InputDecoration(
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(7),
            //       borderSide: BorderSide(
            //         width: 0,
            //         color: AppColors.blackColor.withOpacity(.5),
            //         style: BorderStyle.none,
            //       ),
            //     ),
            //     enabledBorder: OutlineInputBorder(
            //       borderSide: BorderSide(
            //           color: AppColors.blackColor.withOpacity(.5), width: 1.0),
            //       borderRadius: BorderRadius.circular(7.0),
            //     ),
            //     focusedBorder: OutlineInputBorder(
            //       borderSide: BorderSide(
            //           color: AppColors.blackColor.withOpacity(.5), width: 1.0),
            //       borderRadius: BorderRadius.circular(7.0),
            //     ),
            //     filled: true,
            //     fillColor: AppColors.whiteColor,
            //     contentPadding: const EdgeInsets.all(7),
            //   ),
            //   onChanged: (newValue) {
            //     setState(() {
            //       selectedValue = newValue;
            //       if (!listSelection.contains(newValue)) {
            //         listSelection.add(newValue);
            //
            //         for (int i = 0; i < categoryList.length; i++) {
            //           debugPrint("categoryList = ${categoryList[i]}");
            //           if (categoryList[i]['categoryName'] == newValue) {
            //             debugPrint("categoryList => $newValue");
            //             // debugPrint(categoryList[i]['id']);
            //             listSelectionId.add("${categoryList[i]['id']}");
            //           }
            //         }
            //       }
            //     });
            //   },
            //   validator: (value) {
            //     if (value == null) {
            //       return 'Please select an Category';
            //     }
            //     return null;
            //   },
            //   items: categoryList.map<DropdownMenuItem<String>>((value) {
            //     return DropdownMenuItem<String>(
            //       value: value['categoryName'],
            //       child: Text(value['categoryName']),
            //     );
            //   }).toList(),
            // ),
            // const SizedBox(
            //   height: 10,
            // ),
            // SizedBox(
            //   height: listSelection.isEmpty ? 0 : 50,
            //   child: ListView.builder(
            //       scrollDirection: Axis.horizontal,
            //       itemCount: listSelection.length,
            //       itemBuilder: (BuildContext context, int index) {
            //         return Container(
            //           margin: const EdgeInsets.only(top: 1, left: 5),
            //           decoration: BoxDecoration(
            //             border: Border.all(
            //               color: AppColors.grayColor99.withOpacity(.3),
            //             ),
            //             color: AppColors.whiteColor,
            //             shape: BoxShape.rectangle,
            //             borderRadius:
            //                 const BorderRadius.all(Radius.circular(30.0)),
            //           ),
            //           child: Row(
            //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //             children: [
            //               Padding(
            //                 padding: const EdgeInsets.fromLTRB(12, 1, 3, 1),
            //                 child: Text(listSelection[index],
            //                     style: TextStyle(
            //                         fontSize: 12.0,
            //                         fontWeight: FontWeight.w600,
            //                         color: AppColors.fontGrayColors)),
            //               ),
            //               InkWell(
            //                 onTap: () {
            //                   setState(() {
            //                     debugPrint("index = $index");
            //                     listSelection.removeAt(index);
            //                     listSelectionId.removeAt(index);
            //                   });
            //                 },
            //                 child: const Padding(
            //                     padding: EdgeInsets.fromLTRB(7, 1, 9, 1),
            //                     child: Icon(
            //                       Icons.close,
            //                       size: 17,
            //                     )),
            //               ),
            //             ],
            //           ),
            //         );
            //       }),
            // ),
            // const SizedBox(
            //   height: 20,
            // ),
            Wrap(
              alignment: WrapAlignment.start ,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 5,
              children: categoryList.map((category) {
                final isSelected = selectedCategoryId == category['id'].toString();
                return ChoiceChip(
                  label: Text(category['categoryName'],textAlign: TextAlign.center,),
                  selected: isSelected,
                  showCheckmark: false,
                  onSelected: (bool selected) {
                    setState(() {
                      selectedCategoryId = category['id'].toString();
                      print('Selected Category ID: $selectedCategoryId');
                    });
                  },
                  selectedColor: Colors.black,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                  shape: StadiumBorder(
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(
              height: 20,
            ),
            ButtonWidget(
                text: 'Next',
                onPressed: () {
                /*  if (formKey.currentState!.validate()) {
                    if (phoneController.text.isNotEmpty) {
                      if (listSelectionId.isNotEmpty) {
                        setState(() {
                          categoriesId = listSelectionId.join(",");
                        });
                        Map<String, dynamic> userFields = {
                          "companyname": companyController.text,
                          "name": nameController.text,
                          "email": emailController.text,
                          "phone": phoneController.text,
                          "companyaddress": addressController.text,
                          "password": passwordController.text,
                          //"categoryId": categoriesId,
                          "categoryId": selectedCategoryId,
                          "role": "Provider",
                        };
                        Get.to(() => const DocumentVerification(),
                            arguments: [userFields, getArgument[0]]);
                      } else {
                        Fluttertoast.showToast(
                            msg: 'Please select category',
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                            timeInSecForIosWeb: 1,
                            backgroundColor: AppColors.themeColor,
                            textColor: Colors.white,
                            fontSize: 15.0);
                      }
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
                  }*/

                  if (formKey.currentState!.validate()) {
                    if (phoneController.text.isNotEmpty) {
                        Map<String, dynamic> userFields = {
                          "companyname": companyController.text,
                          "name": nameController.text,
                          "email": emailController.text,
                          "country_code": countryCode.toString(),
                          "phone": phoneController.text,
                          "companyaddress": addressController.text,
                          "password": passwordController.text,
                          //"categoryId": categoriesId,
                          "categoryId": selectedCategoryId,
                          "role": "Provider",
                        };
                        Get.to(() => const DocumentVerification(),
                            arguments: [userFields, getArgument[0]]);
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
            if (getArgument[0] == "1")
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 5),
                        height: 1,
                        width: MediaQuery.of(context).size.width / 2 - 76,
                        color: AppColors.inputColor,
                      ),
                      Text(
                        'or Continue with',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                            color: AppColors.fontLiteColors),
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 5),
                        height: 1,
                        width: MediaQuery.of(context).size.width / 2 - 76,
                        color: AppColors.inputColor,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 17,
                  ),
                  InkWell(
                    onTap: () {
                      registrationController.signInWithGoogle();
                    },
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.fontLiteColors,
                          ),
                          color: AppColors.whiteColor,
                          shape: BoxShape.rectangle,
                          borderRadius:
                              const BorderRadius.all(Radius.circular(7.0)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/google.svg',
                                height: 18,
                              ),
                              const SizedBox(
                                width: 7,
                              ),
                              Text(
                                'Continue with Google',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.blackColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 19,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blackColor),
                      ),
                      InkWell(
                        onTap: () {
                          Get.to(() => LoginScreen());
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Login',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                                color: AppColors.themeColor),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
          ]));

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    return null;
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
        // _getResponse();
      }
    });
  }

  getCategoryLists() {
    var url = BaseUrl.getCategories;
    HttpService.getData(url).then((response) {
      setState(() {
        // ignore: avoid_print
        debugPrint(response.body.toString());
        Map<String, dynamic> responseJson = json.decode(response.body);

        if (responseJson['status']) {
          categoryList = responseJson['data'] as List;
          // Iterable list = responseJson['data'];
          // expertise1 = list.map((model) => Expertise.fromJson(model)).toList();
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
