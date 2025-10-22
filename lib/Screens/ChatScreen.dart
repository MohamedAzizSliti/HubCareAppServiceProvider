
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/route_manager.dart';

import '../../Constants/AppConstants.dart';
import '../../Constants/BaseUrl.dart';
import '../../Constants/HttpService.dart';
import '../../Constants/SharedPreference.dart';
import '../Constants/ColorCodes.dart';
import '../Constants/ConstImage.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  TextStyle editText = TextStyle(
      fontSize: 14.0, fontWeight: FontWeight.w600, color: AppColors.blackColor);

  TextStyle hintText = TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.w600,
      color: AppColors.fontGrayColors);

  final ScrollController _controller = ScrollController();
  final messageController = TextEditingController();
  bool isLoading = false;
  var chatList = [];
  Timer? timer;

  var userId ="";
  var receiverId ="";
  var token ="";
  dynamic argumentData = Get.arguments;
  @override
  void initState() {
    super.initState();
    receiverId = argumentData[0];
    SharedPreference.getString(AppConstants.userId).then((v){
      setState(() {
        userId = v;
      });
    });
    SharedPreference.getString(AppConstants.loginToken).then((v){
      setState(() {
        token = v;
        getMessages();
      timer = Timer.periodic(const Duration(seconds: 15), (timer) {
          //code to run on every 12 seconds
          getMessages();

          });

        if(chatList.isNotEmpty){
          _animateToLast();
        }
      });
    });
  }
  cancelTimer() {
    timer?.cancel();
    timer = null;
  }
  @override
  void dispose() {
    super.dispose();
    cancelTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            InkWell(
                onTap: () {
                  Get.back();
                },
                child: ConstImage().buildSvgImage('backArrow.svg', 37)),
            const SizedBox(
              width: 7,
            ),
            ClipOval(
              child: SizedBox.fromSize(
                size: const Size.fromRadius(23),
                // Image radius
                child: //argumentData[2].isEmpty ?
                SvgPicture.asset(
                  'assets/avatar.svg',
                  fit: BoxFit.cover,
                  height: 25,
                )
                    /*: Image.network(
                  argumentData[2],
                  fit: BoxFit.cover,
                  height: 35,
                ),*/
              ),
            ),

            const SizedBox(
              width: 5,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  //argumentData[1],
                  'Name',
                  style: TextStyle(
                      fontSize: 13.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.fontColors),
                ),


               /* Row(
                  children: [
                    Icon(Icons.circle,color: AppColors.blueColor,size: 10,),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      'online',
                      style: TextStyle(
                          fontSize: 13.0,
                          fontWeight: FontWeight.w500,
                          color: AppColors.fontGrayColors),
                    ),
                  ],
                ),*/
              ],
            ),
          ],
        ),
      ),
body: Padding(padding: const EdgeInsets.fromLTRB(0, 15, 0, 2),
child: Column(children: [
  Expanded(
    child: ListView.builder(
      controller: _controller,
      itemCount: 2,//chatList.length,
      shrinkWrap: true,
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      // physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {

        return Container(
          padding: const EdgeInsets.only(
              left: 14, right: 14, top: 14, bottom: 14),
          child: Column(
            children: [
              Align(
                //alignment: (chatList[index]['sender'].toString() == userId
                alignment: (index /2  == 0
                    ? Alignment.topRight
                    : Alignment.topLeft),
                child: Container(
                    child:
                   index /2  != 0
                    //chatList[index]['sender'].toString() != userId
                        ? Container(
                        decoration: BoxDecoration(
                          // borderRadius: BorderRadius.circular(15),

                            borderRadius:
                            const BorderRadius.only(
                              topRight: Radius.circular(18),
                              topLeft: Radius.circular(18),
                              bottomRight: Radius.circular(18),
                            ),
                            color: AppColors.themeColor),
                        padding: const EdgeInsets.all(16),
                        child:Text(
                          //chatList[index]['content'],
                          'hyy',
                          style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black),
                        )
                            )
                        : Container(
                        decoration: BoxDecoration(
                          // borderRadius: BorderRadius.circular(15),

                            borderRadius:
                            const BorderRadius.only(
                              topLeft: Radius.circular(18),
                              topRight: Radius.circular(18),
                              bottomLeft: Radius.circular(18),
                            ),
                            color: Colors.grey.shade200
                          /* (messages[index].messageType == "receiver"
                                        ? Colors.grey.shade200
                                        : ColorSelect.ThemeColor),*/
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          //chatList[index]['content'],
                          'hello',
                          style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black),
                        )
                           )),
              ),
              const SizedBox(
                height: 1,
              ),
              Align(
                alignment: index /2 != 0
               // chatList[index]['sender'].toString() != userId
                    ? Alignment.topLeft
                    : Alignment.topRight,
                child: Text(
                  //chatList[index]['formatted_created_at'],
                  '9:15 Am',
                  style: TextStyle(
                      fontSize: 12,
                      color: AppColors.fontGrayColors),
                ),
              ),
            ],
          ),
        );
      },
    ),
  ),
Container(
  decoration: BoxDecoration(
    border: Border.all(
      color: AppColors.grayLightColor,
    ),
    color: AppColors.whiteColor.withOpacity(.9),
    shape: BoxShape.rectangle,
    borderRadius: const BorderRadius.all(Radius.circular(1.0)),
  ),
  padding: const EdgeInsets.all(9),
  child: Row(children: [
    Expanded(
      child: TextFormField(
        controller: messageController,
        style: editText,
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          hintText: 'Write your message',
          hintStyle:
          TextStyle(fontSize: 14, color: AppColors.fontGrayColors),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide:  BorderSide(
              width: 0,
              color: AppColors.grayColor99.withOpacity(.3),
              style: BorderStyle.none,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: AppColors.grayColor99.withOpacity(.3), width: 1.0),
            borderRadius: BorderRadius.circular(7.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: AppColors.grayColor99.withOpacity(.3), width: 1.0),
            borderRadius: BorderRadius.circular(7.0),
          ),
          filled: true,
          fillColor: Colors.white.withOpacity(.1),
          contentPadding: const EdgeInsets.all(7),

        ),
        onChanged: (value) {
          setState(() {
          });
        },

      ),
    ),
    const SizedBox(width: 5,),
    InkWell(
      onTap: () {
        if(messageController.text.isNotEmpty) {
          sendMessage();
        }else{

        }
      },
        child: ConstImage().buildSvgImage('send.svg', 37))
  ],),
)
]),),
    );
  }


  /// -----------------------  Send Message ------------------------ ///

  sendMessage() async {
    try {
      dynamic data = {
        "receiver_id": receiverId,
        "content": messageController.text,
      };

      HttpService.postJsonWithHeader(BaseUrl.messagesSend, data,token).then((response) {
        setState(() {
          Map<String, dynamic> responseJson = json.decode(response.body);
          // Loader.hide();
          isLoading = false;
          if (responseJson['status']) {
            debugPrint(responseJson.toString());
            messageController.text = "";
            getMessages();
          } else {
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

  _animateToLast() {
    debugPrint('scroll down');
    _controller.animateTo(
      _controller.position.maxScrollExtent,
      curve: Curves.easeOut,
      duration: const Duration(milliseconds: 500),
    );
  }

  ///--------- Get Messages ---------///

  getMessages() {
    var url = "${BaseUrl.getMessages}user_id=$receiverId";
    HttpService.getDataWithHeader(url, token).then((response) {
      if(mounted) {
        setState(() {
          // ignore: avoid_print
          debugPrint(response.body.toString());
          Map<String, dynamic> responseJson = json.decode(response.body);

          if (responseJson['status']) {
            isLoading = false;
            chatList = responseJson['data'] as List;
            if(chatList.isNotEmpty){
              _animateToLast();
            }

            Timer(const Duration(seconds: 3), () {
              //code to run on every 5 seconds
              if (chatList.isNotEmpty) {
                _controller.jumpTo(_controller.position.maxScrollExtent);
              }
            });
          } else {
            isLoading = false;
            /*Fluttertoast.showToast(
              msg: responseJson['message'],
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              timeInSecForIosWeb: 1,
              backgroundColor: AppColors.themeColor,
              textColor: Colors.white,
              fontSize: 16.0);*/
          }
        });
      }
    });
  }

}
