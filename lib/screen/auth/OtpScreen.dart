import 'dart:async';
import 'dart:convert';

import 'package:ac_service/model/auth/OtpVerificationResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/BottomNavigationScreen.dart';
import 'package:ac_service/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/auth/SendOtpResponseModel.dart';
import '../../utils/app_utils.dart';

class OtpScreen extends StatefulWidget {
  final String mobileNumber;
  const OtpScreen({super.key,required this.mobileNumber});

  @override
  BaseState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends BaseState<OtpScreen> {

  TextEditingController otpController = TextEditingController();
  FocusNode inputNode = FocusNode();
  String strPin = "";
  String mobileNumber = "";
  bool visibilityResend = false;
  bool _isLoadingResend = false;
  bool _isLoading = false;
  late Timer _timer;
  int _start = 60;



  @override
  void initState() {
    mobileNumber = (widget as OtpScreen).mobileNumber;
    startTimer();
    // Future.delayed(const Duration(seconds: 1),(){
    //   openKeyboard();
    // });
    super.initState();
  }

  void openKeyboard() {
    FocusScope.of(context).requestFocus(inputNode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, backgroundColor: white),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 14,right: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Image.asset(
                'assets/images/logo.png',
                width: MediaQuery.of(context).size.width * 0.5,
              ),

              Gap(20),
              Text("Verify OTP",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18),),
              Gap(10),

              RichText(
                textAlign: TextAlign.start,
                text: TextSpan(
                  style:  TextStyle(fontSize: 16, color: black, fontWeight: FontWeight.w400),
                  children: [
                    TextSpan(
                      text: 'We sent an OTP to your number',
                      style:  TextStyle(fontSize: 16, color: black, fontWeight: FontWeight.w400),
                    ),
                    TextSpan(
                      text: "\nEnter it below to continue.",
                      style:  TextStyle(fontSize: 16, color: black, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: 30, bottom: 10, left: 30, right: 30),
                child: PinCodeTextField(
                  focusNode: inputNode,
                  autoDisposeControllers: false,
                  controller: otpController,
                  appContext: context,
                  pastedTextStyle: const TextStyle(
                    color: black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  textStyle: const TextStyle(fontSize: 16,fontWeight: FontWeight.w600, color: black),
                  length: 4,
                  autoFocus: true,
                  obscureText: false,
                  blinkWhenObscuring: true,
                  autoDismissKeyboard: true,
                  animationType: AnimationType.fade,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderWidth: 1,
                    fieldHeight: 50,
                    fieldWidth: 50,
                    activeColor: black,
                    selectedColor: brandColor,
                    disabledColor: borderGray,
                    inactiveColor: borderGray,
                    activeFillColor: Colors.transparent,
                    selectedFillColor: Colors.transparent,
                    inactiveFillColor: Colors.transparent,
                  ),
                  cursorColor: black,
                  animationDuration: const Duration(milliseconds: 300),
                  enableActiveFill: true,
                  keyboardType: TextInputType.number,
                  onCompleted: (v) async {
                    FocusScope.of(context).unfocus();
                      _verifyOtp(v);
                  },
                  onChanged: (value) {
                    if (value.length == 4)
                    {
                      FocusScope.of(context).unfocus();
                      _verifyOtp(value);
                    }
                  },
                  beforeTextPaste: (text) {
                    return true;
                  },
                ),
              ),

              !visibilityResend
                  ? Container(
                margin: EdgeInsets.only(left: 20,right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(color: black,strokeWidth: 3),
                    ),
                    RichText(
                      text: TextSpan(
                        style: getTextfiledStyle(),
                        children: [
                          WidgetSpan(child: Gap(10)),
                          TextSpan(
                            text: '   Waiting For OTP... ',
                            style: getTextfiledStyle(),
                          ),
                          TextSpan(
                            text: "00 :",
                            style: getTextfiledStyleBold(),
                          ),
                          TextSpan(
                            text:_start < 10 ? " 0$_start Second" : " $_start Seconds",
                            style: getTextfiledStyleBold(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
                  :
              Container(
                alignment: Alignment.centerRight,
                margin: EdgeInsets.only(left: 20,right: 20),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () async {
                    FocusScope.of(context).requestFocus(FocusNode());
                    setState(() {
                      visibilityResend = false;
                      _isLoadingResend = false;
                      _start = 60;
                    });
                    if (isOnline)
                    {
                      startTimer();
                      _callOTPApi();
                    }else{
                      noInterNet(context);
                    }
                  },
                  child: const Text("Resend OTP",style: TextStyle(fontSize: 16, color: brandColor, fontWeight: FontWeight.w500),),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 24),
                width: MediaQuery.of(context).size.width,
                child: getCommonButton(
                  'Verify OTP', _isLoading, () {
                      FocusScope.of(context).unfocus();
                      String otp = otpController.text;
                      if(otp.isEmpty)
                      {
                        showToast("Please enter OTP", context);
                      }
                      else if(otp.length != 4)
                      {
                        showToast("Please enter 4 digit OTP", context);
                      }
                      else
                      {
                        _verifyOtp(otp);
                      }
                    },
                )
                ,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void startTimer() {
    const oneSec = Duration(milliseconds: 1000);
    _timer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_start == 0) {
          setState(() {
            visibilityResend = true;
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  _verifyOtp(String otp) async{
    if(isOnline)
    {
      try{
        if(mounted){
          setState(() {
            _isLoading = true;
          });
        }
        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiUrl + apiVerifyOtp);
        Map<String, String> jsonBody = {
          "otp": otp,
          "contact_number": mobileNumber
        };

        final response = await http.post(url, body: jsonBody);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = OtpVerificationResponseModel.fromJson(user);

        if(statusCode == 200 && dataResponse.success == 1)
        {
          print("Display otp verify data : ${dataResponse.userData?.name ?? ""}");
          if(dataResponse.userData != null)
          {

            UserData data = dataResponse.userData ?? UserData();

            print("Display data : $data");

            await sessionManager.createLoginSession(
                        data.token ?? "",
                "${data.userId}",
                data.name ?? "",
                data.email ?? "",
                data.contactNo ?? "",
                data.userType ?? "",
              data.roleId ?? ""
            );

            print("Display stored response : ${sessionManager.getUserType()}");

            sessionManager.setPermissionsList(data.permissions ?? []);
            print("SESSION MANAGER List Data === ${jsonEncode(sessionManager.getPermissionsList())}");

            showToast(dataResponse.message, context);
            setState(() {
              _isLoading = false;
            });
            Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => BottomNavigationScreen()), (Route<dynamic> route) => false);
          }
        }
        else
        {
          if(dataResponse.message?.isNotEmpty ?? false)
          {
            showToast(dataResponse.message, context);
          }
        }

        if(mounted)
        {
          setState(() {
            _isLoading = false;
          });
        }

      }
      catch(e)
      {
        print("Failed to verify otp : $e");
      }
    }
    else
    {
      noInterNet(context);
    }
  }


  _callOTPApi() async{
     try{
        setState(() {
          _isLoading = true;
        });

        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiUrl + apiSendOtp);

        Map<String, String> jsonBody = {
          "contact_number": mobileNumber,
        };


        final response = await http.post(url, body: jsonBody);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = SendOtpResponseModel.fromJson(user);

        if(statusCode == 200 && dataResponse.success == 1)
        {
          showToast(dataResponse.message, context);
          setState(() {
            _isLoading = false;
          });
        }
        else
        {
          if(dataResponse.message?.isNotEmpty ?? false)
          {
            showToast(dataResponse.message, context);
          }
          print("success code is 0 ${dataResponse.message}");
        }

        setState(() {
          _isLoading = false;
        });
      }
      catch(e){
        if(mounted)
        {
          setState(() {
            _isLoading = false;
          });
        }
        print("Failed to resend otp :$e");
      }
  }

  @override
  void dispose() {
    _timer.cancel();
    otpController.dispose();
    inputNode.dispose();
    super.dispose();
  }

  @override
  void castStatefulWidget() {
    widget is OtpScreen;
  }
}
