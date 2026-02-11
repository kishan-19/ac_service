import 'dart:convert';
/// success : 1
/// message : "User Details Found"
/// userData : {"user_id":"1","name":"test","email":"kishan.rr@gmail.com","contact_no":"7567771058","password":"","user_type":"","role_id":"2","is_active":"1","company_name":"coronation ","area":"Pinnacle ","city":"Ahmedabad ","state":"Gujarat ","pincode":"363655","profile_picture":"1770210994Screenshot_20250418-120132.jpg","experience":"1 years","service":"AC Repair","created_at":"1767952023","updated_at":"1770210994","deleted_at":"","role_name":"Technician"}

ProfileScreenResponseModel profileScreenResponseModelFromJson(String str) => ProfileScreenResponseModel.fromJson(json.decode(str));
String profileScreenResponseModelToJson(ProfileScreenResponseModel data) => json.encode(data.toJson());
class ProfileScreenResponseModel {
  ProfileScreenResponseModel({
      num? success, 
      String? message, 
      UserData? userData,}){
    _success = success;
    _message = message;
    _userData = userData;
}

  ProfileScreenResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _userData = json['data'] != null ? UserData.fromJson(json['data']) : null;
  }
  num? _success;
  String? _message;
  UserData? _userData;
ProfileScreenResponseModel copyWith({  num? success,
  String? message,
  UserData? userData,
}) => ProfileScreenResponseModel(  success: success ?? _success,
  message: message ?? _message,
  userData: userData ?? _userData,
);
  num? get success => _success;
  String? get message => _message;
  UserData? get userData => _userData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_userData != null) {
      map['data'] = _userData?.toJson();
    }
    return map;
  }

}

/// user_id : "1"
/// name : "test"
/// email : "kishan.rr@gmail.com"
/// contact_no : "7567771058"
/// password : ""
/// user_type : ""
/// role_id : "2"
/// is_active : "1"
/// company_name : "coronation "
/// area : "Pinnacle "
/// city : "Ahmedabad "
/// state : "Gujarat "
/// pincode : "363655"
/// profile_picture : "1770210994Screenshot_20250418-120132.jpg"
/// experience : "1 years"
/// service : "AC Repair"
/// created_at : "1767952023"
/// updated_at : "1770210994"
/// deleted_at : ""
/// role_name : "Technician"

UserData userDataFromJson(String str) => UserData.fromJson(json.decode(str));
String userDataToJson(UserData data) => json.encode(data.toJson());
class UserData {
  UserData({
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
    String? totalEarning,}){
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

  UserData.fromJson(dynamic json) {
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
  String? _totalEarning;
UserData copyWith({  String? userId,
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
  String? totalEarning,
}) => UserData(  userId: userId ?? _userId,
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
  String? get totalEarning => _totalEarning;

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