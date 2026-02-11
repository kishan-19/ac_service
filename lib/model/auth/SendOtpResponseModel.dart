import 'dart:convert';
/// success : 1
/// message : "OTP sent successfully."
/// otp : 5177

SendOtpResponseModel sendOtpResponseModelFromJson(String str) => SendOtpResponseModel.fromJson(json.decode(str));
String sendOtpResponseModelToJson(SendOtpResponseModel data) => json.encode(data.toJson());
class SendOtpResponseModel {
  SendOtpResponseModel({
      num? success, 
      String? message, 
      num? otp,}){
    _success = success;
    _message = message;
    _otp = otp;
}

  SendOtpResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _otp = json['otp'];
  }
  num? _success;
  String? _message;
  num? _otp;
SendOtpResponseModel copyWith({  num? success,
  String? message,
  num? otp,
}) => SendOtpResponseModel(  success: success ?? _success,
  message: message ?? _message,
  otp: otp ?? _otp,
);
  num? get success => _success;
  String? get message => _message;
  num? get otp => _otp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    map['otp'] = _otp;
    return map;
  }

}