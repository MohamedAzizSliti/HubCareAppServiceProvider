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
      // --- A ---
      '+93': 'AF', // Afghanistan
      '+355': 'AL', // Albania
      '+213': 'DZ', // Algeria
      '+376': 'AD', // Andorra
      '+244': 'AO', // Angola
      '+1264': 'AI', // Anguilla (NANP)
      '+672': 'AQ', // Antarctica
      '+1268': 'AG', // Antigua & Barbuda (NANP)
      '+54': 'AR', // Argentina
      '+374': 'AM', // Armenia
      '+297': 'AW', // Aruba
      '+61': 'AU', // Australia
      '+43': 'AT', // Austria
      '+994': 'AZ', // Azerbaijan
      // --- B ---
      '+1242': 'BS', // Bahamas (NANP)
      '+973': 'BH', // Bahrain
      '+880': 'BD', // Bangladesh
      '+1246': 'BB', // Barbados (NANP)
      '+375': 'BY', // Belarus
      '+32': 'BE', // Belgium
      '+501': 'BZ', // Belize
      '+229': 'BJ', // Benin
      '+1441': 'BM', // Bermuda (NANP)
      '+975': 'BT', // Bhutan
      '+591': 'BO', // Bolivia
      '+387': 'BA', // Bosnia & Herzegovina
      '+267': 'BW', // Botswana
      '+55': 'BR', // Brazil
      '+1284': 'VG', // British Virgin Islands (NANP)
      '+673': 'BN', // Brunei
      '+359': 'BG', // Bulgaria
      '+226': 'BF', // Burkina Faso
      '+257': 'BI', // Burundi
      // --- C ---
      '+855': 'KH', // Cambodia
      '+237': 'CM', // Cameroon
      '+1': 'CA', // Canada (NANP) - General NANP entry, but often separated from US
      '+238': 'CV', // Cape Verde
      '+1345': 'KY', // Cayman Islands (NANP)
      '+236': 'CF', // Central African Republic
      '+235': 'TD', // Chad
      '+56': 'CL', // Chile
      '+86': 'CN', // China
      '+6189164': 'CX', // Christmas Island (part of AU +61)
      '+6189162': 'CC', // Cocos (Keeling) Islands (part of AU +61)
      '+57': 'CO', // Colombia
      '+269': 'KM', // Comoros
      '+242': 'CG', // Congo - Brazzaville
      '+243': 'CD', // Congo - Kinshasa (DRC)
      '+682': 'CK', // Cook Islands
      '+506': 'CR', // Costa Rica
      '+385': 'HR', // Croatia
      '+53': 'CU', // Cuba
      '+599': 'CW', // Curaçao (Used to be Netherlands Antilles)
      '+357': 'CY', // Cyprus
      '+420': 'CZ', // Czech Republic
      // --- D ---
      '+45': 'DK', // Denmark
      '+253': 'DJ', // Djibouti
      '+1767': 'DM', // Dominica (NANP)
      '+1809': 'DO', // Dominican Republic (NANP)
      '+1829': 'DO', // Dominican Republic (NANP)
      '+1849': 'DO', // Dominican Republic (NANP)
      // --- E ---
      '+593': 'EC', // Ecuador
      '+20': 'EG', // Egypt
      '+503': 'SV', // El Salvador
      '+240': 'GQ', // Equatorial Guinea
      '+291': 'ER', // Eritrea
      '+372': 'EE', // Estonia
      '+251': 'ET', // Ethiopia
      // --- F ---
      '+500': 'FK', // Falkland Islands
      '+298': 'FO', // Faroe Islands
      '+679': 'FJ', // Fiji
      '+358': 'FI', // Finland
      '+33': 'FR', // France
      '+594': 'GF', // French Guiana
      '+689': 'PF', // French Polynesia
      // --- G ---
      '+241': 'GA', // Gabon
      '+220': 'GM', // Gambia
      '+995': 'GE', // Georgia
      '+49': 'DE', // Germany
      '+233': 'GH', // Ghana
      '+350': 'GI', // Gibraltar
      '+30': 'GR', // Greece
      '+299': 'GL', // Greenland
      '+1473': 'GD', // Grenada (NANP)
      '+590': 'GP', // Guadeloupe (French Antilles)
      '+1671': 'GU', // Guam (NANP)
      '+502': 'GT', // Guatemala
      '+44': 'GG', // Guernsey (UK Crown Dependency)
      '+224': 'GN', // Guinea
      '+245': 'GW', // Guinea-Bissau
      '+592': 'GY', // Guyana
      // --- H ---
      '+509': 'HT', // Haiti
      '+504': 'HN', // Honduras
      '+852': 'HK', // Hong Kong
      '+36': 'HU', // Hungary
      // --- I ---
      '+354': 'IS', // Iceland
      '+91': 'IN', // India
      '+62': 'ID', // Indonesia
      '+98': 'IR', // Iran
      '+964': 'IQ', // Iraq
      '+353': 'IE', // Ireland
      '+44': 'IM', // Isle of Man (UK Crown Dependency)
      '+972': 'IL', // Israel
      '+39': 'IT', // Italy (official code)
      // --- J ---
      '+1876': 'JM', // Jamaica (NANP)
      '+81': 'JP', // Japan
      '+44': 'JE', // Jersey (UK Crown Dependency)
      '+962': 'JO', // Jordan
      // --- K ---
      '+7': 'KZ', // Kazakhstan (shares with RU)
      '+254': 'KE', // Kenya
      '+686': 'KI', // Kiribati
      '+965': 'KW', // Kuwait
      '+996': 'KG', // Kyrgyzstan
      // --- L ---
      '+856': 'LA', // Laos
      '+371': 'LV', // Latvia
      '+961': 'LB', // Lebanon
      '+266': 'LS', // Lesotho
      '+231': 'LR', // Liberia
      '+218': 'LY', // Libya
      '+423': 'LI', // Liechtenstein
      '+370': 'LT', // Lithuania
      '+352': 'LU', // Luxembourg
      // --- M ---
      '+853': 'MO', // Macao
      '+389': 'MK', // Macedonia (North Macedonia)
      '+261': 'MG', // Madagascar
      '+265': 'MW', // Malawi
      '+60': 'MY', // Malaysia
      '+960': 'MV', // Maldives
      '+223': 'ML', // Mali
      '+356': 'MT', // Malta
      '+692': 'MH', // Marshall Islands
      '+596': 'MQ', // Martinique (French Antilles)
      '+222': 'MR', // Mauritania
      '+230': 'MU', // Mauritius
      '+262': 'YT', // Mayotte
      '+52': 'MX', // Mexico
      '+691': 'FM', // Micronesia
      '+373': 'MD', // Moldova
      '+377': 'MC', // Monaco
      '+976': 'MN', // Mongolia
      '+382': 'ME', // Montenegro
      '+1664': 'MS', // Montserrat (NANP)
      '+212': 'MA', // Morocco
      '+258': 'MZ', // Mozambique
      '+95': 'MM', // Myanmar (Burma)
      // --- N ---
      '+264': 'NA', // Namibia
      '+674': 'NR', // Nauru
      '+977': 'NP', // Nepal
      '+31': 'NL', // Netherlands
      '+599': 'AN', // Netherlands Antilles (Legacy code for Curaçao/Sint Maarten)
      '+687': 'NC', // New Caledonia
      '+64': 'NZ', // New Zealand
      '+505': 'NI', // Nicaragua
      '+227': 'NE', // Niger
      '+234': 'NG', // Nigeria
      '+683': 'NU', // Niue
      '+672': 'NF', // Norfolk Island
      '+850': 'KP', // North Korea
      '+1670': 'MP', // Northern Mariana Islands (NANP)
      '+47': 'NO', // Norway
      // --- O ---
      '+968': 'OM', // Oman
      // --- P ---
      '+92': 'PK', // Pakistan
      '+680': 'PW', // Palau
      '+970': 'PS', // Palestine
      '+507': 'PA', // Panama
      '+675': 'PG', // Papua New Guinea
      '+595': 'PY', // Paraguay
      '+51': 'PE', // Peru
      '+63': 'PH', // Philippines
      '+48': 'PL', // Poland
      '+351': 'PT', // Portugal
      '+1787': 'PR', // Puerto Rico (NANP)
      '+1939': 'PR', // Puerto Rico (NANP)
      // --- Q ---
      '+974': 'QA', // Qatar
      // --- R ---
      '+40': 'RO', // Romania
      '+7': 'RU', // Russia (shares with KZ)
      '+250': 'RW', // Rwanda
      // --- S ---
      '+290': 'SH', // Saint Helena, Ascension and Tristan da Cunha
      '+1869': 'KN', // St. Kitts & Nevis (NANP)
      '+1758': 'LC', // St. Lucia (NANP)
      '+590': 'BL', // St. Barthélemy
      '+508': 'PM', // St. Pierre & Miquelon
      '+1784': 'VC', // St. Vincent & Grenadines (NANP)
      '+685': 'WS', // Samoa
      '+378': 'SM', // San Marino
      '+239': 'ST', // São Tomé & Príncipe
      '+966': 'SA', // Saudi Arabia
      '+221': 'SN', // Senegal
      '+381': 'RS', // Serbia
      '+248': 'SC', // Seychelles
      '+232': 'SL', // Sierra Leone
      '+65': 'SG', // Singapore
      '+1721': 'SX', // Sint Maarten (NANP)
      '+421': 'SK', // Slovakia
      '+386': 'SI', // Slovenia
      '+677': 'SB', // Solomon Islands
      '+252': 'SO', // Somalia
      '+27': 'ZA', // South Africa
      '+82': 'KR', // South Korea
      '+211': 'SS', // South Sudan
      '+34': 'ES', // Spain
      '+94': 'LK', // Sri Lanka
      '+249': 'SD', // Sudan
      '+597': 'SR', // Suriname
      '+47': 'SJ', // Svalbard & Jan Mayen (part of NO +47)
      '+268': 'SZ', // Eswatini (Swaziland)
      '+46': 'SE', // Sweden
      '+41': 'CH', // Switzerland
      '+963': 'SY', // Syria
      // --- T ---
      '+886': 'TW', // Taiwan
      '+992': 'TJ', // Tajikistan
      '+255': 'TZ', // Tanzania
      '+66': 'TH', // Thailand
      '+670': 'TL', // Timor-Leste
      '+228': 'TG', // Togo
      '+690': 'TK', // Tokelau
      '+676': 'TO', // Tonga
      '+1868': 'TT', // Trinidad & Tobago (NANP)
      '+216': 'TN', // Tunisia
      '+90': 'TR', // Turkey
      '+993': 'TM', // Turkmenistan
      '+1649': 'TC', // Turks & Caicos Islands (NANP)
      '+688': 'TV', // Tuvalu
      // --- U ---
      '+256': 'UG', // Uganda
      '+380': 'UA', // Ukraine
      '+971': 'AE', // United Arab Emirates
      '+44': 'GB', // United Kingdom
      '+1': 'US', // United States (NANP) - General NANP entry
      '+598': 'UY', // Uruguay
      '+998': 'UZ', // Uzbekistan
      // --- V ---
      '+678': 'VU', // Vanuatu
      '+379': 'VA', // Vatican City (more specific code, avoids +39 conflict)
      '+58': 'VE', // Venezuela
      '+84': 'VN', // Vietnam
      '+1340': 'VI', // U.S. Virgin Islands (NANP)
      // --- W ---
      '+681': 'WF', // Wallis & Futuna
      // --- Y ---
      '+967': 'YE', // Yemen
      // --- Z ---
      '+260': 'ZM', // Zambia
      '+263': 'ZW', // Zimbabwe
    };

    bool _enableBtn = false;
    bool isLoading = false;
    bool isApproved = false;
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
                            // Add this after your profile image widget or at the top of the form
                            if (isApproved)
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.all(12),
                                margin: EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: Colors.blue[50],
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.blue[200]!),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.info_outline, color: Colors.blue[600], size: 20),
                                    SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Your profile has been activated. Company name, email, phone, and service category cannot be changed.',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.blue[800],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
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
                    style: smallText.copyWith(
                      color: isApproved ? Colors.grey : AppColors.blackColor,
                    ),
                    decoration: InputField().inputDecoration(
                      'Enter company name',
                      AppColors.whiteColor,
                      AppColors.blackColor.withOpacity(.5),
                    ).copyWith(
                      enabled: !isApproved, // Disable when approved
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'please enter company name';
                      } else {
                        return null;
                      }
                    },
                    readOnly: isApproved, // Make read-only when approved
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
                    key: phoneFieldKey,
                    controller: phoneController,
                    flagsButtonPadding: const EdgeInsets.all(4),
                    dropdownIconPosition: IconPosition.trailing,
                    initialCountryCode: initialCountryCode,
                    enabled: !isApproved, // Disable when approved
                    style: smallText.copyWith(
                      color: isApproved ? Colors.grey : AppColors.blackColor,
                    ),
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
                          color: AppColors.blackColor.withOpacity(.5),
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(7.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.blackColor.withOpacity(.5),
                          width: 1.0,
                        ),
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
                    onChanged: isApproved ? null : (phone) { // Disable onChanged when approved
                      setState(() {
                        initialCountryCode = phone.countryCode;
                        country_code = phone.countryCode;
                      });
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
                    style: smallText.copyWith(
                      color: isApproved ? Colors.grey : AppColors.blackColor,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputField().inputDecoration(
                      'Enter your mail id',
                      AppColors.whiteColor,
                      AppColors.blackColor.withOpacity(.5),
                    ).copyWith(
                      enabled: !isApproved, // Disable when approved
                    ),
                    validator: _validateEmail,
                    readOnly: isApproved, // Make read-only when approved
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
                            color: isSelected ? Colors.white : (isApproved ? Colors.grey : Colors.black),
                          ),
                        ),
                        selected: isSelected,
                        showCheckmark: false,
                        selectedColor: Colors.black,
                        backgroundColor: isApproved ? Colors.grey[200] : Colors.white,
                        shape: StadiumBorder(
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        onSelected: isApproved ? null : (bool selected) { // Disable selection when approved
                          if (isSelected) return;
                          setState(() {
                            print("SELECTED CAT ID-> "+ categoryId);
                            selectedCategoryId = categoryId;

                            SharedPreference.putString(AppConstants.categoryId, selectedCategoryId.toString());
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
              print('CATEGORY ID--> '+ responseJson['user']['categoryId'].toString());
              SharedPreference.putString(AppConstants.categoryId, responseJson['user']['categoryId'].toString());

              // country_code = /*responseJson['user']['country_code'] ??*/ "+974";
              phoneController.text = responseJson['user']['phone'] ?? "";

            // Map the country code (like +974) to a valid ISO code for IntlPhoneField
              initialCountryCode = countryDialCodeToISO[country_code] ?? 'QA'; // default to India
              print('COIUNTRY initialCountryCode--> '+ initialCountryCode);
              isApproved = responseJson['user']['isApproved'] ?? false;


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
  print('COUNTRY CODE-> '+ countryDialCodeToISO[country_code].toString());
      var request = http.MultipartRequest('PUT', url);
      request.headers.addAll(headers);
      request.fields['name'] = nameController.text.trim();
      request.fields['email'] = emailController.text.trim();
      request.fields['companyname'] = companyNameController.text.trim();
      request.fields['phone'] = phoneController.text.trim();
      request.fields['companyaddress'] = addressController.text.trim();
      request.fields['discription'] = descriptionController.text.trim();
      request.fields['country_code'] =  country_code.toString().trim();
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
