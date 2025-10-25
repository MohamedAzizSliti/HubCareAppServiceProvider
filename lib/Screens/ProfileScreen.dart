import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'package:http/http.dart' as http;

import '../Constants/AppConstants.dart';
import '../Constants/BaseUrl.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/ConnectivityUtil.dart';
import '../Constants/HttpService.dart';
import '../Constants/InputField.dart';
import '../Constants/SharedPreference.dart';
import '../Widgets/button_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
  TextEditingController companyNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  Key phoneFieldKey = UniqueKey();

  final Map<String, String> countryDialCodeToISO = {
    '+93': 'AF', // Afghanistan
    '+355': 'AL',
    '+213': 'DZ',
    '+376': 'AD',
    '+244': 'AO',
    '+54': 'AR',
    '+374': 'AM',
    '+61': 'AU',
    '+43': 'AT',
    '+994': 'AZ',
    '+973': 'BH',
    '+880': 'BD',
    '+375': 'BY',
    '+32': 'BE',
    '+501': 'BZ',
    '+229': 'BJ',
    '+975': 'BT',
    '+591': 'BO',
    '+387': 'BA',
    '+267': 'BW',
    '+55': 'BR',
    '+673': 'BN',
    '+359': 'BG',
    '+226': 'BF',
    '+257': 'BI',
    '+855': 'KH',
    '+237': 'CM',
    '+1': 'US', // USA / Canada / multiple NANP countries
    '+238': 'CV',
    '+236': 'CF',
    '+235': 'TD',
    '+56': 'CL',
    '+86': 'CN',
    '+57': 'CO',
    '+269': 'KM',
    '+242': 'CG',
    '+243': 'CD',
    '+682': 'CK',
    '+506': 'CR',
    '+385': 'HR',
    '+53': 'CU',
    '+357': 'CY',
    '+420': 'CZ',
    '+45': 'DK',
    '+253': 'DJ',
    '+593': 'EC',
    '+20': 'EG',
    '+503': 'SV',
    '+240': 'GQ',
    '+291': 'ER',
    '+372': 'EE',
    '+251': 'ET',
    '+679': 'FJ',
    '+358': 'FI',
    '+33': 'FR',
    '+995': 'GE',
    '+49': 'DE',
    '+233': 'GH',
    '+30': 'GR',
    '+502': 'GT',
    '+224': 'GN',
    '+245': 'GW',
    '+592': 'GY',
    '+509': 'HT',
    '+504': 'HN',
    '+852': 'HK',
    '+36': 'HU',
    '+354': 'IS',
    '+91': 'IN',
    '+62': 'ID',
    '+98': 'IR',
    '+964': 'IQ',
    '+353': 'IE',
    '+972': 'IL',
    '+39': 'IT',
    '+81': 'JP',
    '+962': 'JO',
    '+7': 'RU',
    '+254': 'KE',
    '+686': 'KI',
    '+850': 'KP',
    '+82': 'KR',
    '+965': 'KW',
    '+996': 'KG',
    '+856': 'LA',
    '+371': 'LV',
    '+961': 'LB',
    '+266': 'LS',
    '+231': 'LR',
    '+218': 'LY',
    '+423': 'LI',
    '+370': 'LT',
    '+352': 'LU',
    '+853': 'MO',
    '+389': 'MK',
    '+261': 'MG',
    '+265': 'MW',
    '+60': 'MY',
    '+960': 'MV',
    '+223': 'ML',
    '+356': 'MT',
    '+692': 'MH',
    '+222': 'MR',
    '+230': 'MU',
    '+52': 'MX',
    '+691': 'FM',
    '+373': 'MD',
    '+377': 'MC',
    '+976': 'MN',
    '+382': 'ME',
    '+212': 'MA',
    '+258': 'MZ',
    '+95': 'MM',
    '+264': 'NA',
    '+977': 'NP',
    '+31': 'NL',
    '+64': 'NZ',
    '+505': 'NI',
    '+227': 'NE',
    '+234': 'NG',
    '+47': 'NO',
    '+968': 'OM',
    '+92': 'PK',
    '+680': 'PW',
    '+507': 'PA',
    '+675': 'PG',
    '+595': 'PY',
    '+51': 'PE',
    '+63': 'PH',
    '+48': 'PL',
    '+351': 'PT',
    '+974': 'QA',
    '+40': 'RO',
    '+250': 'RW',
    '+966': 'SA',
    '+221': 'SN',
    '+381': 'RS',
    '+248': 'SC',
    '+232': 'SL',
    '+65': 'SG',
    '+421': 'SK',
    '+386': 'SI',
    '+27': 'ZA',
    '+34': 'ES',
    '+94': 'LK',
    '+249': 'SD',
    '+597': 'SR',
    '+268': 'SZ',
    '+46': 'SE',
    '+41': 'CH',
    '+963': 'SY',
    '+886': 'TW',
    '+992': 'TJ',
    '+255': 'TZ',
    '+66': 'TH',
    '+228': 'TG',
    '+676': 'TO',
    '+216': 'TN',
    '+90': 'TR',
    '+993': 'TM',
    '+688': 'TV',
    '+256': 'UG',
    '+380': 'UA',
    '+971': 'AE',
    '+44': 'GB',
    '+598': 'UY',
    '+998': 'UZ',
    '+678': 'VU',
    '+39': 'VA',
    '+58': 'VE',
    '+84': 'VN',
    '+967': 'YE',
    '+260': 'ZM',
    '+263': 'ZW',
  };

  bool _enableBtn = false;
  bool isLoading = false;
  var token = "";
  var categoriesId = "";
  var country_code = "";
  String? selectedValue;
  String profile = '';
  File _pickedImage1 = File("");
  File _pickedImage = File("");
  PickedFile? imageFile;
  String initialCountryCode = 'IN'; // default

  final List<dynamic> listSelection = [];
  final List<dynamic> listSelectionId = [];
  var categoryList = [];
  var selectedCategoryList = [];
  String selectedCategory ="";
  String selectedCategoryId = "1";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SharedPreference.getString(AppConstants.loginToken).then((value) {
      setState(() {
        token = value;
        debugPrint('token : $token');
        isLoading = true;
        getCategoryLists();
      //  getSelectedCategories();
        getProfile();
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
                      child: SvgPicture.asset('assets/backArrow.svg', height: 28,)),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Account Management',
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
            body: SingleChildScrollView(
                child: Padding(
                    padding: const EdgeInsets.fromLTRB(15, 35, 15, 5),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 15,
                          ),
                          InkWell(
                            onTap: () {
                              // _showChoiceDialog(context);
                            },
                            child: Center(
                              child: SizedBox(
                                width: 110,
                                height: 110,
                                child: Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius:
                                      BorderRadius.circular(55),
                                      // Adjust the radius as needed
                                      child: _pickedImage.path.isNotEmpty
                                          ? Image.file(
                                        _pickedImage,
                                        fit: BoxFit.cover,
                                      )
                                          : profile.isNotEmpty
                                          ? Image.network(
                                          "${BaseUrl.imageUrl}${profile}",
                                        fit: BoxFit.cover,
                                        width: 90,
                                        height: 90,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Icon(Icons.person, size: 90);
                                          }
                                      )
                                          : Image.asset(
                                        'assets/user.png',
                                        height: 90,
                                        width: 90,
                                      ),
                                    ),
                                    Positioned(
                                        right: 25,
                                        bottom: 1,
                                        child: InkWell(
                                            onTap: () {
                                               _showChoiceDialog(context);
                                            },
                                            child: SvgPicture.asset(
                                                'assets/add_pic.svg'))),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          buildFormView()
                        ])))),
        if (isLoading)
          Center(
            child: CircularProgressIndicator(
              color: AppColors.themeColor,
            ),
          ),
      ],
    );
  }

  Widget buildFormView() =>
      Form(
          key: formKey,
          // onChanged: () => setState(() => _enableBtn = formKey.currentState!.validate()),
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
                  controller: companyNameController,
                  style: smallText,
                  decoration: InputField().inputDecoration('Enter company name',
                      AppColors.whiteColor,
                      AppColors.blackColor.withOpacity(.5)),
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
                      AppColors.whiteColor,
                      AppColors.blackColor.withOpacity(.5)),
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
                  key: phoneFieldKey, // ✅ important

                  controller: phoneController,
                  flagsButtonPadding: const EdgeInsets.all(4),
                  dropdownIconPosition: IconPosition.trailing,
                  initialCountryCode: initialCountryCode, // dynamically assigned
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
                  validator: (value) {
                    if (value == null || value.number.isEmpty) {
                      return 'Please enter a phone number';
                    }
                    return null;
                  },
                  onChanged: (phone) {
                    debugPrint("Full Number: ${phone.completeNumber}");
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
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputField().inputDecoration(
                        'Enter your mail id',
                        AppColors.whiteColor,
                        AppColors.blackColor.withOpacity(.5)),
                    validator: _validateEmail
                ),

                const SizedBox(
                  height: 20,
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
             /*  old dropDown  DropdownButtonFormField<String>(
                  value: selectedValue,
                  hint: Text('Select Category',
                      style: TextStyle(
                          fontSize: 14,
                          color: AppColors.blackColor.withOpacity(.5))),
                  decoration: InputDecoration(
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
                  ),
                  onChanged: (newValue) {
                    setState(() {
                      selectedValue = newValue;
                      if (!listSelection.contains(newValue)) {
                        listSelection.add(newValue);

                        for (int i = 0; i < categoryList.length; i++) {
                          debugPrint("categoryList = ${categoryList[i]}");
                          if (categoryList[i]['categoryName'] == newValue) {
                            debugPrint("categoryList => $newValue");
                            // debugPrint(categoryList[i]['id']);
                            listSelectionId.add("${categoryList[i]['id']}");
                          }
                        }
                      }
                    });
                  },
                  *//*validator: (value) {
                    if (value == null) {
                      return 'Please select an Category';
                    }
                    return null;
                  },*//*
                  items: categoryList.map<DropdownMenuItem<String>>((value) {
                    return DropdownMenuItem<String>(
                      value: value['categoryName'],
                      child: Text(value['categoryName']),
                    );
                  }).toList(),
                ),
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: listSelection.isEmpty ? 0 : 50,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: listSelection.length,
                      itemBuilder:
                          (BuildContext context, int index) {
                        return Container(
                          margin: const EdgeInsets.only(
                              top: 1, left: 5),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.grayColor99
                                  .withOpacity(.3),
                            ),
                            color: AppColors.whiteColor,
                            shape: BoxShape.rectangle,
                            borderRadius: const BorderRadius.all(
                                Radius.circular(30.0)),
                          ),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                    12, 1, 3, 1),
                                child: Text(listSelection[index],
                                    style: TextStyle(
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors
                                            .fontGrayColors)),
                              ),
                              *//*InkWell(
                                onTap: () {
                                  setState(() {
                                    debugPrint("index = $index");
                                    listSelection.removeAt(index);
                                    listSelectionId.removeAt(index);
                                  });
                                },
                                child: const Padding(
                                    padding: EdgeInsets.fromLTRB(
                                        7, 1, 9, 1),
                                    child: Icon(
                                      Icons.close,
                                      size: 17,
                                    )),
                              ),*//*
                            ],
                          ),
                        );
                      }),
                ),*/
                Wrap(
                  spacing: 8,
                  children: categoryList.map((category) {
                    final String categoryId = category['id'].toString();
                    final bool isSelected = selectedCategoryId == categoryId;

                    return ChoiceChip(
                      label: Text(
                        category['categoryName'],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: Colors.black,
                      backgroundColor: Colors.white,
                      shape: StadiumBorder(
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      onSelected: (bool selected) {
                        if (isSelected) return;
                        setState(() {
                          selectedCategoryId = categoryId;
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(
                  height: 20,
                ),
                Text.rich(
                  textAlign: TextAlign.center,
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Description / About ',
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
                  controller: descriptionController,
                  style: editText,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Write here',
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
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'please enter about/description';
                    } else {
                      return null;
                    }
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                ButtonWidget(
                    text: 'Save Changes',
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        if (phoneController.text.isNotEmpty) {
                          setState(() {
                            if(listSelectionId.isNotEmpty) {
                              categoriesId = listSelectionId.join(",");
                            }
                          });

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

  /// ----------- getProfile -----------///

  getProfile() {
    var url = BaseUrl.getProfile;
    debugPrint('Token $token');
    HttpService.getDataWithHeader(url, token).then((response) {
      setState(() {
        // ignore: avoid_print
        debugPrint(response.body.toString());
        Map<String, dynamic> responseJson = json.decode(response.body);
        isLoading = false;
          if (responseJson['status'] == true) {
            phoneController.text = responseJson['user']['phone'] ?? "";
            country_code = responseJson['user']['country_code'] ?? "+974";
            nameController.text = responseJson['user']['name'] ?? "";
            companyNameController.text = responseJson['user']['companyname'] ?? "";
            emailController.text = responseJson['user']['email'] ?? "";
            addressController.text = responseJson['user']['companyaddress'] ?? "";
            descriptionController.text = responseJson['user']['discription'] ?? "";
            profile = responseJson['user']['profile_image'] ?? "";

            categoryList.forEach((action){
              if(action['id'].toString() == responseJson['user']['categoryId'].toString()){
                selectedCategoryId = action['id'];
              }
            });
            // country_code = /*responseJson['user']['country_code'] ??*/ "+974";
            phoneController.text = responseJson['user']['phone'] ?? "";
            print('COIUNTRY CODE--> '+ country_code);

          // Map the country code (like +974) to a valid ISO code for IntlPhoneField
            initialCountryCode = countryDialCodeToISO[country_code] ?? 'QA'; // default to India
            print('COIUNTRY initialCountryCode--> '+ initialCountryCode);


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
      // ✅ Force rebuild IntlPhoneField by changing its key
      setState(() {
        phoneFieldKey = UniqueKey();
      });
    });
  }

  /// ----------- Update profile ------------- ///

  updateProfile() async {
    var url = Uri.parse(BaseUrl.updateProfile);
    Map<String, String> headers = {
      "Accept": "application/json",
      'Authorization': 'Bearer $token'
    };

    var request = http.MultipartRequest('PUT', url);
    request.headers.addAll(headers);
    request.fields['name'] = nameController.text.trim();
    request.fields['email'] = emailController.text.trim();
    request.fields['companyname'] = companyNameController.text.trim();
    request.fields['phone'] = phoneController.text.trim();
    request.fields['companyaddress'] = addressController.text.trim();
    request.fields['discription'] = descriptionController.text.trim();
    request.fields['country_code'] = initialCountryCode.toString().trim();
   // old dropDown request.fields['categoryId'] = categoriesId;
    request.fields['categoryId'] = selectedCategoryId;


    if (_pickedImage.path.isNotEmpty) {
      final mimeType = lookupMimeType(_pickedImage.path);
      final multipartFile = await http.MultipartFile.fromPath(
        'profileImage',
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

        if (resposne1["status"]) {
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

  /// ------------ Check Internet Connection -------------- ///

  Future<void> _checkConnectivity() async {
    bool isConnected = await ConnectivityUtil.checkConnectivity(context);
    setState(() {
      if (isConnected) {
        setState(() {
          isLoading = true;
        });
        updateProfile();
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

  getSelectedCategories() {
    var url = BaseUrl.getSelectedCategories;
    HttpService.getDataWithHeader(url, token).then((response) {
      setState(() {
        // ignore: avoid_print
        debugPrint(response.body.toString());
        Map<String, dynamic> responseJson = json.decode(response.body);

        if (responseJson['status']) {
          selectedCategoryList = responseJson['categories'] as List;
          for (var cat in selectedCategoryList) {
            listSelection.add(cat['service_name']);
          }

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
}
