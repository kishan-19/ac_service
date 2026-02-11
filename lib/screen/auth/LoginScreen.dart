import 'dart:convert';

import 'package:ac_service/model/auth/SendOtpResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';
import 'OtpScreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  BaseState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends BaseState<LoginScreen> {

  bool _isLoading = false;

  TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, backgroundColor: white),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 14,right: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: MediaQuery.of(context).size.width * 0.5,
              ),
              Gap(30),
              Text("Sign In",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 20),),
              Gap(6),
              Text("Enter your phone number to receive a one-time code.",style: getRegularTextStyle(),),
              Gap(30),
              TextField(
                style: const TextStyle(
                  color: black,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0,
                ),
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                maxLength: 10,
                controller: phoneController,
                textAlign: TextAlign.left,
                keyboardType: TextInputType.number,
                cursorColor: black,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly, // only digits allowed
                ],
                decoration: const InputDecoration(
                  counterText: "",
                  hintText: "Enter Your Mobile Number",
                ),
              ),
              Container(
                padding: const EdgeInsets.only(top: 30),
                width: MediaQuery.of(context).size.width,
                child: getCommonButton("Send OTP", _isLoading, () {
                  if (phoneController.text.isEmpty)
                  {
                    showSnackBar('Please enter mobile number', context);
                  }
                  else if (phoneController.text.length <= 7)
                  {
                    showSnackBar('Please enter valid mobile number', context);
                  }
                  else if (phoneController.text.length >= 13)
                  {
                    showSnackBar('Please enter valid mobile number', context);
                  }
                  else
                  {
                    _callOTPApi();
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _callOTPApi() async{
    if(isOnline)
    {
      try{
        setState(() {
          _isLoading = true;
        });

        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiUrl + apiSendOtp);

        Map<String, String> jsonBody = {
            "contact_number": phoneController.value.text,
          };


        final response = await http.post(url, body: jsonBody);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = SendOtpResponseModel.fromJson(user);

        if(statusCode == 200 && dataResponse.success == 1)
        {
          showToast(dataResponse.message, context);
          startActivity(context, OtpScreen(mobileNumber: phoneController.text));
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
        print("Failed to send otp :$e");
      }
    }
    else
    {
      noInterNet(context);
    }
  }


  @override
  void castStatefulWidget() {
    widget is LoginScreen;
  }
}
