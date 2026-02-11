import 'dart:convert';
/// success : 1
/// message : "OTP verified successfully."
/// user : {"user_id":"1","name":"Admin User","email":"admin@coronation.in","contact_no":"9725059006","password":null,"user_type":"admin","role_id":"1","is_active":"1","created_at":"1767952023","updated_at":null,"deleted_at":null,"token":"eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpZCI6IjEiLCJBUElfVElNRSI6MTc2ODI4MjY4Mn0._ru7kDrspksPT_zVEXjZj_aDxWlNJ3sJMsIPMeMrEpc","permissions":[{"category":"Masters","pages":[{"permission_id":"2","role_id":"1","page_id":"2","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Employees","sort_order":"1","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"0","is_approve":"0","is_overwrite":"0"},{"permission_id":"1","role_id":"1","page_id":"1","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Users","sort_order":"2","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"3","role_id":"1","page_id":"3","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Jobs","sort_order":"3","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"4","role_id":"1","page_id":"5","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Services","sort_order":"4","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"5","role_id":"1","page_id":"24","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Terms & Conditions","sort_order":"6","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"0","is_approve":"0","is_overwrite":"0"},{"permission_id":"6","role_id":"1","page_id":"32","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Invoices","sort_order":"18","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"1","is_overwrite":"0"}]}]}

OtpVerificationResponseModel otpVerificationResponseModelFromJson(String str) => OtpVerificationResponseModel.fromJson(json.decode(str));
String otpVerificationResponseModelToJson(OtpVerificationResponseModel data) => json.encode(data.toJson());
class OtpVerificationResponseModel {
  OtpVerificationResponseModel({
      num? success, 
      String? message,
    UserData? userData,}){
    _success = success;
    _message = message;
    _userData = userData;
}

  OtpVerificationResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _userData = json['user'] != null ? UserData.fromJson(json['user']) : null;
  }
  num? _success;
  String? _message;
  UserData? _userData;
OtpVerificationResponseModel copyWith({  num? success,
  String? message,
  UserData? user,
}) => OtpVerificationResponseModel(  success: success ?? _success,
  message: message ?? _message,
  userData: userData ?? userData,
);
  num? get success => _success;
  String? get message => _message;
  UserData? get userData => _userData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_userData != null) {
      map['user'] = _userData?.toJson();
    }
    return map;
  }

}

/// user_id : "1"
/// name : "Admin User"
/// email : "admin@coronation.in"
/// contact_no : "9725059006"
/// password : null
/// user_type : "admin"
/// role_id : "1"
/// is_active : "1"
/// created_at : "1767952023"
/// updated_at : null
/// deleted_at : null
/// token : "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpZCI6IjEiLCJBUElfVElNRSI6MTc2ODI4MjY4Mn0._ru7kDrspksPT_zVEXjZj_aDxWlNJ3sJMsIPMeMrEpc"
/// permissions : [{"category":"Masters","pages":[{"permission_id":"2","role_id":"1","page_id":"2","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Employees","sort_order":"1","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"0","is_approve":"0","is_overwrite":"0"},{"permission_id":"1","role_id":"1","page_id":"1","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Users","sort_order":"2","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"3","role_id":"1","page_id":"3","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Jobs","sort_order":"3","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"4","role_id":"1","page_id":"5","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Services","sort_order":"4","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"5","role_id":"1","page_id":"24","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Terms & Conditions","sort_order":"6","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"0","is_approve":"0","is_overwrite":"0"},{"permission_id":"6","role_id":"1","page_id":"32","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Invoices","sort_order":"18","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"1","is_overwrite":"0"}]}]

UserData userFromJson(String str) => UserData.fromJson(json.decode(str));
String userToJson(UserData data) => json.encode(data.toJson());
class UserData {
  UserData({
      String? userId, 
      String? name, 
      String? email, 
      String? contactNo, 
      dynamic password, 
      String? userType, 
      String? roleId, 
      String? isActive, 
      String? createdAt, 
      dynamic updatedAt, 
      dynamic deletedAt, 
      String? token, 
      List<Permissions>? permissions,}){
    _userId = userId;
    _name = name;
    _email = email;
    _contactNo = contactNo;
    _password = password;
    _userType = userType;
    _roleId = roleId;
    _isActive = isActive;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
    _token = token;
    _permissions = permissions;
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
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
    _token = json['token'];
    if (json['permissions'] != null) {
      _permissions = [];
      json['permissions'].forEach((v) {
        _permissions?.add(Permissions.fromJson(v));
      });
    }
  }
  String? _userId;
  String? _name;
  String? _email;
  String? _contactNo;
  dynamic _password;
  String? _userType;
  String? _roleId;
  String? _isActive;
  String? _createdAt;
  dynamic _updatedAt;
  dynamic _deletedAt;
  String? _token;
  List<Permissions>? _permissions;
  UserData copyWith({  String? userId,
  String? name,
  String? email,
  String? contactNo,
  dynamic password,
  String? userType,
  String? roleId,
  String? isActive,
  String? createdAt,
  dynamic updatedAt,
  dynamic deletedAt,
  String? token,
  List<Permissions>? permissions,
}) => UserData(  userId: userId ?? _userId,
  name: name ?? _name,
  email: email ?? _email,
  contactNo: contactNo ?? _contactNo,
  password: password ?? _password,
  userType: userType ?? _userType,
  roleId: roleId ?? _roleId,
  isActive: isActive ?? _isActive,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deletedAt: deletedAt ?? _deletedAt,
  token: token ?? _token,
  permissions: permissions ?? _permissions,
);
  String? get userId => _userId;
  String? get name => _name;
  String? get email => _email;
  String? get contactNo => _contactNo;
  dynamic get password => _password;
  String? get userType => _userType;
  String? get roleId => _roleId;
  String? get isActive => _isActive;
  String? get createdAt => _createdAt;
  dynamic get updatedAt => _updatedAt;
  dynamic get deletedAt => _deletedAt;
  String? get token => _token;
  List<Permissions>? get permissions => _permissions;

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
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['deleted_at'] = _deletedAt;
    map['token'] = _token;
    if (_permissions != null) {
      map['permissions'] = _permissions?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// category : "Masters"
/// pages : [{"permission_id":"2","role_id":"1","page_id":"2","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Employees","sort_order":"1","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"0","is_approve":"0","is_overwrite":"0"},{"permission_id":"1","role_id":"1","page_id":"1","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Users","sort_order":"2","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"3","role_id":"1","page_id":"3","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Jobs","sort_order":"3","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"4","role_id":"1","page_id":"5","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Services","sort_order":"4","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"0","is_overwrite":"0"},{"permission_id":"5","role_id":"1","page_id":"24","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Terms & Conditions","sort_order":"6","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"0","is_approve":"0","is_overwrite":"0"},{"permission_id":"6","role_id":"1","page_id":"32","category":"Masters","view":"1","add":"1","update":"1","delete":"1","export":"1","approve":"1","overwrite":"","name":"Invoices","sort_order":"18","is_active":"1","is_view":"1","is_add":"1","is_update":"1","is_delete":"1","is_export":"1","is_approve":"1","is_overwrite":"0"}]

Permissions permissionsFromJson(String str) => Permissions.fromJson(json.decode(str));
String permissionsToJson(Permissions data) => json.encode(data.toJson());
class Permissions {
  Permissions({
      String? category, 
      List<Pages>? pages,}){
    _category = category;
    _pages = pages;
}

  Permissions.fromJson(dynamic json) {
    _category = json['category'];
    if (json['pages'] != null) {
      _pages = [];
      json['pages'].forEach((v) {
        _pages?.add(Pages.fromJson(v));
      });
    }
  }
  String? _category;
  List<Pages>? _pages;
Permissions copyWith({  String? category,
  List<Pages>? pages,
}) => Permissions(  category: category ?? _category,
  pages: pages ?? _pages,
);
  String? get category => _category;
  List<Pages>? get pages => _pages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['category'] = _category;
    if (_pages != null) {
      map['pages'] = _pages?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// permission_id : "2"
/// role_id : "1"
/// page_id : "2"
/// category : "Masters"
/// view : "1"
/// add : "1"
/// update : "1"
/// delete : "1"
/// export : "1"
/// approve : "1"
/// overwrite : ""
/// name : "Employees"
/// sort_order : "1"
/// is_active : "1"
/// is_view : "1"
/// is_add : "1"
/// is_update : "1"
/// is_delete : "1"
/// is_export : "0"
/// is_approve : "0"
/// is_overwrite : "0"

Pages pagesFromJson(String str) => Pages.fromJson(json.decode(str));
String pagesToJson(Pages data) => json.encode(data.toJson());
class Pages {
  Pages({
      String? permissionId, 
      String? roleId, 
      String? pageId, 
      String? category, 
      String? view, 
      String? add, 
      String? update, 
      String? delete, 
      String? export, 
      String? approve, 
      String? overwrite, 
      String? name, 
      String? sortOrder, 
      String? isActive, 
      String? isView, 
      String? isAdd, 
      String? isUpdate, 
      String? isDelete, 
      String? isExport, 
      String? isApprove, 
      String? isOverwrite,}){
    _permissionId = permissionId;
    _roleId = roleId;
    _pageId = pageId;
    _category = category;
    _view = view;
    _add = add;
    _update = update;
    _delete = delete;
    _export = export;
    _approve = approve;
    _overwrite = overwrite;
    _name = name;
    _sortOrder = sortOrder;
    _isActive = isActive;
    _isView = isView;
    _isAdd = isAdd;
    _isUpdate = isUpdate;
    _isDelete = isDelete;
    _isExport = isExport;
    _isApprove = isApprove;
    _isOverwrite = isOverwrite;
}

  Pages.fromJson(dynamic json) {
    _permissionId = json['permission_id'];
    _roleId = json['role_id'];
    _pageId = json['page_id'];
    _category = json['category'];
    _view = json['view'];
    _add = json['add'];
    _update = json['update'];
    _delete = json['delete'];
    _export = json['export'];
    _approve = json['approve'];
    _overwrite = json['overwrite'];
    _name = json['name'];
    _sortOrder = json['sort_order'];
    _isActive = json['is_active'];
    _isView = json['is_view'];
    _isAdd = json['is_add'];
    _isUpdate = json['is_update'];
    _isDelete = json['is_delete'];
    _isExport = json['is_export'];
    _isApprove = json['is_approve'];
    _isOverwrite = json['is_overwrite'];
  }
  String? _permissionId;
  String? _roleId;
  String? _pageId;
  String? _category;
  String? _view;
  String? _add;
  String? _update;
  String? _delete;
  String? _export;
  String? _approve;
  String? _overwrite;
  String? _name;
  String? _sortOrder;
  String? _isActive;
  String? _isView;
  String? _isAdd;
  String? _isUpdate;
  String? _isDelete;
  String? _isExport;
  String? _isApprove;
  String? _isOverwrite;
Pages copyWith({  String? permissionId,
  String? roleId,
  String? pageId,
  String? category,
  String? view,
  String? add,
  String? update,
  String? delete,
  String? export,
  String? approve,
  String? overwrite,
  String? name,
  String? sortOrder,
  String? isActive,
  String? isView,
  String? isAdd,
  String? isUpdate,
  String? isDelete,
  String? isExport,
  String? isApprove,
  String? isOverwrite,
}) => Pages(  permissionId: permissionId ?? _permissionId,
  roleId: roleId ?? _roleId,
  pageId: pageId ?? _pageId,
  category: category ?? _category,
  view: view ?? _view,
  add: add ?? _add,
  update: update ?? _update,
  delete: delete ?? _delete,
  export: export ?? _export,
  approve: approve ?? _approve,
  overwrite: overwrite ?? _overwrite,
  name: name ?? _name,
  sortOrder: sortOrder ?? _sortOrder,
  isActive: isActive ?? _isActive,
  isView: isView ?? _isView,
  isAdd: isAdd ?? _isAdd,
  isUpdate: isUpdate ?? _isUpdate,
  isDelete: isDelete ?? _isDelete,
  isExport: isExport ?? _isExport,
  isApprove: isApprove ?? _isApprove,
  isOverwrite: isOverwrite ?? _isOverwrite,
);
  String? get permissionId => _permissionId;
  String? get roleId => _roleId;
  String? get pageId => _pageId;
  String? get category => _category;
  String? get view => _view;
  String? get add => _add;
  String? get update => _update;
  String? get delete => _delete;
  String? get export => _export;
  String? get approve => _approve;
  String? get overwrite => _overwrite;
  String? get name => _name;
  String? get sortOrder => _sortOrder;
  String? get isActive => _isActive;
  String? get isView => _isView;
  String? get isAdd => _isAdd;
  String? get isUpdate => _isUpdate;
  String? get isDelete => _isDelete;
  String? get isExport => _isExport;
  String? get isApprove => _isApprove;
  String? get isOverwrite => _isOverwrite;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['permission_id'] = _permissionId;
    map['role_id'] = _roleId;
    map['page_id'] = _pageId;
    map['category'] = _category;
    map['view'] = _view;
    map['add'] = _add;
    map['update'] = _update;
    map['delete'] = _delete;
    map['export'] = _export;
    map['approve'] = _approve;
    map['overwrite'] = _overwrite;
    map['name'] = _name;
    map['sort_order'] = _sortOrder;
    map['is_active'] = _isActive;
    map['is_view'] = _isView;
    map['is_add'] = _isAdd;
    map['is_update'] = _isUpdate;
    map['is_delete'] = _isDelete;
    map['is_export'] = _isExport;
    map['is_approve'] = _isApprove;
    map['is_overwrite'] = _isOverwrite;
    return map;
  }

}