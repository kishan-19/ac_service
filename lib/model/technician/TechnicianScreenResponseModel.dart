import 'dart:convert';
/// success : 1
/// message : "Technician List Found"
/// total_records : "2"
/// TechnicianData : [{"user_id":"3","name":"Jeet Patel","email":"jeet@coronation.in","contact_no":"9825589659","password":"","user_type":"user","role_id":"2","is_active":"1","company_name":"Saltpixels","area":"Bopal","city":"Ahmedabad","state":"Gujarat","pincode":"380015","profile_picture":"http://192.168.29.97/ac_portal/api/assets/uploads/profiles/1770205968image_(13)_(1).png","experience":"5 years","service":"Repair Service","created_at":"04-Feb-2026","updated_at":"04-Feb-2026","deleted_at":"","total_earning":1000},{"user_id":"1","name":"test","email":"kishan.r@gmail.com","contact_no":"7567771058","password":"","user_type":"user","role_id":"2","is_active":"1","company_name":"coronation pvt","area":"Pinnacle ","city":"Ahmedabad ","state":"Gujarat ","pincode":"363655","profile_picture":"http://192.168.29.97/ac_portal/api/assets/uploads/profiles/17702132571766745302_App_Icon.png","experience":"1 years","service":"AC Repair","created_at":"09-Jan-2026","updated_at":"04-Feb-2026","deleted_at":"","total_earning":0}]

TechnicianScreenResponseModel technicianScreenResponseModelFromJson(String str) => TechnicianScreenResponseModel.fromJson(json.decode(str));
String technicianScreenResponseModelToJson(TechnicianScreenResponseModel data) => json.encode(data.toJson());
class TechnicianScreenResponseModel {
  TechnicianScreenResponseModel({
      num? success, 
      String? message, 
      String? totalRecords, 
      List<TechnicianData>? technicianData,}){
    _success = success;
    _message = message;
    _totalRecords = totalRecords;
    _technicianData = technicianData;
}

  TechnicianScreenResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _totalRecords = json['total_records'];
    if (json['data'] != null) {
      _technicianData = [];
      json['data'].forEach((v) {
        _technicianData?.add(TechnicianData.fromJson(v));
      });
    }
  }
  num? _success;
  String? _message;
  String? _totalRecords;
  List<TechnicianData>? _technicianData;
TechnicianScreenResponseModel copyWith({  num? success,
  String? message,
  String? totalRecords,
  List<TechnicianData>? technicianData,
}) => TechnicianScreenResponseModel(  success: success ?? _success,
  message: message ?? _message,
  totalRecords: totalRecords ?? _totalRecords,
  technicianData: technicianData ?? _technicianData,
);
  num? get success => _success;
  String? get message => _message;
  String? get totalRecords => _totalRecords;
  List<TechnicianData>? get technicianData => _technicianData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    map['total_records'] = _totalRecords;
    if (_technicianData != null) {
      map['data'] = _technicianData?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// user_id : "3"
/// name : "Jeet Patel"
/// email : "jeet@coronation.in"
/// contact_no : "9825589659"
/// password : ""
/// user_type : "user"
/// role_id : "2"
/// is_active : "1"
/// company_name : "Saltpixels"
/// area : "Bopal"
/// city : "Ahmedabad"
/// state : "Gujarat"
/// pincode : "380015"
/// profile_picture : "http://192.168.29.97/ac_portal/api/assets/uploads/profiles/1770205968image_(13)_(1).png"
/// experience : "5 years"
/// service : "Repair Service"
/// created_at : "04-Feb-2026"
/// updated_at : "04-Feb-2026"
/// deleted_at : ""
/// total_earning : 1000

TechnicianData technicianDataFromJson(String str) => TechnicianData.fromJson(json.decode(str));
String technicianDataToJson(TechnicianData data) => json.encode(data.toJson());
class TechnicianData {
  TechnicianData({
      String? userId, 
      String? name, 
      String? email, 
      String? contactNo, 
      String? password, 
      String? userType, 
      String? roleId, 
      String? isActive, 
      String? companyName, 
      String? area, 
      String? city, 
      String? state, 
      String? pincode, 
      String? profilePicture, 
      String? experience, 
      String? service, 
      String? createdAt, 
      String? updatedAt, 
      String? deletedAt, 
      String? roleName,
      num? totalEarning,}){
    _userId = userId;
    _name = name;
    _email = email;
    _contactNo = contactNo;
    _password = password;
    _userType = userType;
    _roleId = roleId;
    _isActive = isActive;
    _companyName = companyName;
    _area = area;
    _city = city;
    _state = state;
    _pincode = pincode;
    _profilePicture = profilePicture;
    _experience = experience;
    _service = service;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
    _roleName = roleName;
    _totalEarning = totalEarning;
}

  TechnicianData.fromJson(dynamic json) {
    _userId = json['user_id'];
    _name = json['name'];
    _email = json['email'];
    _contactNo = json['contact_no'];
    _password = json['password'];
    _userType = json['user_type'];
    _roleId = json['role_id'];
    _isActive = json['is_active'];
    _companyName = json['company_name'];
    _area = json['area'];
    _city = json['city'];
    _state = json['state'];
    _pincode = json['pincode'];
    _profilePicture = json['profile_picture'];
    _experience = json['experience'];
    _service = json['service'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
    _roleName = json['role_name'];
    _totalEarning = json['total_earning'];
  }
  String? _userId;
  String? _name;
  String? _email;
  String? _contactNo;
  String? _password;
  String? _userType;
  String? _roleId;
  String? _isActive;
  String? _companyName;
  String? _area;
  String? _city;
  String? _state;
  String? _pincode;
  String? _profilePicture;
  String? _experience;
  String? _service;
  String? _createdAt;
  String? _updatedAt;
  String? _deletedAt;
  String? _roleName;
  num? _totalEarning;
TechnicianData copyWith({  String? userId,
  String? name,
  String? email,
  String? contactNo,
  String? password,
  String? userType,
  String? roleId,
  String? isActive,
  String? companyName,
  String? area,
  String? city,
  String? state,
  String? pincode,
  String? profilePicture,
  String? experience,
  String? service,
  String? createdAt,
  String? updatedAt,
  String? deletedAt,
  String? roleName,
  num? totalEarning,
}) => TechnicianData(  userId: userId ?? _userId,
  name: name ?? _name,
  email: email ?? _email,
  contactNo: contactNo ?? _contactNo,
  password: password ?? _password,
  userType: userType ?? _userType,
  roleId: roleId ?? _roleId,
  isActive: isActive ?? _isActive,
  companyName: companyName ?? _companyName,
  area: area ?? _area,
  city: city ?? _city,
  state: state ?? _state,
  pincode: pincode ?? _pincode,
  profilePicture: profilePicture ?? _profilePicture,
  experience: experience ?? _experience,
  service: service ?? _service,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deletedAt: deletedAt ?? _deletedAt,
  roleName: roleName ?? _roleName,
  totalEarning: totalEarning ?? _totalEarning,
);
  String? get userId => _userId;
  String? get name => _name;
  String? get email => _email;
  String? get contactNo => _contactNo;
  String? get password => _password;
  String? get userType => _userType;
  String? get roleId => _roleId;
  String? get isActive => _isActive;
  String? get companyName => _companyName;
  String? get area => _area;
  String? get city => _city;
  String? get state => _state;
  String? get pincode => _pincode;
  String? get profilePicture => _profilePicture;
  String? get experience => _experience;
  String? get service => _service;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get deletedAt => _deletedAt;
  String? get roleName => _roleName;
  num? get totalEarning => _totalEarning;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['user_id'] = _userId;
    map['name'] = _name;
    map['email'] = _email;
    map['contact_no'] = _contactNo;
    map['password'] = _password;
    map['user_type'] = _userType;
    map['role_id'] = _roleId;
    map['is_active'] = _isActive;
    map['company_name'] = _companyName;
    map['area'] = _area;
    map['city'] = _city;
    map['state'] = _state;
    map['pincode'] = _pincode;
    map['profile_picture'] = _profilePicture;
    map['experience'] = _experience;
    map['service'] = _service;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['deleted_at'] = _deletedAt;
    map['role_name'] = _roleName;
    map['total_earning'] = _totalEarning;
    return map;
  }

}