import 'dart:convert';
/// success : 1
/// message : "Service List Found"
/// total_records : "1"
/// serviceData : [{"service_id":"2","name":"Test Service","is_active":"1","created_at":"12-Jan-2026","updated_at":"12-Jan-2026","deleted_at":""}]

ServiceScreenResponseModel serviceScreenResponseModelFromJson(String str) => ServiceScreenResponseModel.fromJson(json.decode(str));
String serviceScreenResponseModelToJson(ServiceScreenResponseModel data) => json.encode(data.toJson());
class ServiceScreenResponseModel {
  ServiceScreenResponseModel({
      num? success, 
      String? message, 
      String? totalRecords, 
      List<ServiceData>? serviceData,}){
    _success = success;
    _message = message;
    _totalRecords = totalRecords;
    _serviceData = serviceData;
}

  ServiceScreenResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _totalRecords = json['total_records'];
    if (json['data'] != null) {
      _serviceData = [];
      json['data'].forEach((v) {
        _serviceData?.add(ServiceData.fromJson(v));
      });
    }
  }
  num? _success;
  String? _message;
  String? _totalRecords;
  List<ServiceData>? _serviceData;
ServiceScreenResponseModel copyWith({  num? success,
  String? message,
  String? totalRecords,
  List<ServiceData>? serviceData,
}) => ServiceScreenResponseModel(  success: success ?? _success,
  message: message ?? _message,
  totalRecords: totalRecords ?? _totalRecords,
  serviceData: serviceData ?? _serviceData,
);
  num? get success => _success;
  String? get message => _message;
  String? get totalRecords => _totalRecords;
  List<ServiceData>? get serviceData => _serviceData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    map['total_records'] = _totalRecords;
    if (_serviceData != null) {
      map['data'] = _serviceData?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// service_id : "2"
/// name : "Test Service"
/// is_active : "1"
/// created_at : "12-Jan-2026"
/// updated_at : "12-Jan-2026"
/// deleted_at : ""

ServiceData serviceDataFromJson(String str) => ServiceData.fromJson(json.decode(str));
String serviceDataToJson(ServiceData data) => json.encode(data.toJson());
class ServiceData {
  ServiceData({
      String? serviceId, 
      String? name, 
      String? isActive, 
      String? createdAt, 
      String? updatedAt, 
      String? deletedAt,}){
    _serviceId = serviceId;
    _name = name;
    _isActive = isActive;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
}

  ServiceData.fromJson(dynamic json) {
    _serviceId = json['service_id'];
    _name = json['name'];
    _isActive = json['is_active'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
  }
  String? _serviceId;
  String? _name;
  String? _isActive;
  String? _createdAt;
  String? _updatedAt;
  String? _deletedAt;
ServiceData copyWith({  String? serviceId,
  String? name,
  String? isActive,
  String? createdAt,
  String? updatedAt,
  String? deletedAt,
}) => ServiceData(  serviceId: serviceId ?? _serviceId,
  name: name ?? _name,
  isActive: isActive ?? _isActive,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deletedAt: deletedAt ?? _deletedAt,
);
  String? get serviceId => _serviceId;
  String? get name => _name;
  String? get isActive => _isActive;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get deletedAt => _deletedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['service_id'] = _serviceId;
    map['name'] = _name;
    map['is_active'] = _isActive;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['deleted_at'] = _deletedAt;
    return map;
  }

}