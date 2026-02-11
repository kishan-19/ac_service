import 'dart:convert';
/// success : 1
/// message : "Job history found"
/// historyData : [{"job_id":"1","name":"Gas Refilling update","contact_no":"8160999033","address":"Salt Pixels","city":"Ahmedabad","pincode":"382424","status":"In Progress","ac_type":"split","job_type":"contract","contract_period":"12 months","service_type":"AC Repair","date":"12-Jan-2026","amount":"11999","assigned_to":"2","remarks":"this is for the testing","created_at":"12-Jan-2026","updated_at":"13-Jan-2026","deleted_at":null,"start_date":"20-Jan-2026","end_date":"20-Jan-2026"},{"job_id":"1","name":"Gas Refilling update","contact_no":"8160999033","address":"Salt Pixels","city":"Ahmedabad","pincode":"382424","status":"In Progress","ac_type":"split","job_type":"contract","contract_period":"12 months","service_type":"AC Repair","date":"12-Jan-2026","amount":"11999","assigned_to":"2","remarks":"this is for the testing","created_at":"12-Jan-2026","updated_at":"13-Jan-2026","deleted_at":null,"start_date":"11-Jan-2026","end_date":"20-Jan-2026"},{"job_id":"1","name":"Gas Refilling update","contact_no":"8160999033","address":"Salt Pixels","city":"Ahmedabad","pincode":"382424","status":"In Progress","ac_type":"split","job_type":"contract","contract_period":"12 months","service_type":"AC Repair","date":"12-Jan-2026","amount":"11999","assigned_to":"2","remarks":"this is for the testing","created_at":"12-Jan-2026","updated_at":"13-Jan-2026","deleted_at":null,"start_date":"20-Jan-2026","end_date":"20-Jan-2026"}]

HistoryScreenResponseModel historyScreenResponseModelFromJson(String str) => HistoryScreenResponseModel.fromJson(json.decode(str));
String historyScreenResponseModelToJson(HistoryScreenResponseModel data) => json.encode(data.toJson());
class HistoryScreenResponseModel {
  HistoryScreenResponseModel({
      num? success, 
      String? message, 
      List<HistoryData>? historyData,}){
    _success = success;
    _message = message;
    _historyData = historyData;
}

  HistoryScreenResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    if (json['data'] != null) {
      _historyData = [];
      json['data'].forEach((v) {
        _historyData?.add(HistoryData.fromJson(v));
      });
    }
  }
  num? _success;
  String? _message;
  List<HistoryData>? _historyData;
HistoryScreenResponseModel copyWith({  num? success,
  String? message,
  List<HistoryData>? historyData,
}) => HistoryScreenResponseModel(  success: success ?? _success,
  message: message ?? _message,
  historyData: historyData ?? _historyData,
);
  num? get success => _success;
  String? get message => _message;
  List<HistoryData>? get historyData => _historyData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_historyData != null) {
      map['data'] = _historyData?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// job_id : "1"
/// name : "Gas Refilling update"
/// contact_no : "8160999033"
/// address : "Salt Pixels"
/// city : "Ahmedabad"
/// pincode : "382424"
/// status : "In Progress"
/// ac_type : "split"
/// job_type : "contract"
/// contract_period : "12 months"
/// service_type : "AC Repair"
/// date : "12-Jan-2026"
/// amount : "11999"
/// assigned_to : "2"
/// remarks : "this is for the testing"
/// created_at : "12-Jan-2026"
/// updated_at : "13-Jan-2026"
/// deleted_at : null
/// start_date : "20-Jan-2026"
/// end_date : "20-Jan-2026"

HistoryData historyDataFromJson(String str) => HistoryData.fromJson(json.decode(str));
String historyDataToJson(HistoryData data) => json.encode(data.toJson());
class HistoryData {
  HistoryData({
      String? jobId, 
      String? name, 
      String? contactNo, 
      String? address, 
      String? city, 
      String? pincode, 
      String? status, 
      String? acType, 
      String? jobType, 
      String? contractPeriod, 
      String? serviceType, 
      String? date, 
      String? amount, 
      String? assignedTo, 
      String? remarks, 
      String? createdAt, 
      String? updatedAt, 
      dynamic deletedAt, 
      String? startDate, 
      String? endDate,}){
    _jobId = jobId;
    _name = name;
    _contactNo = contactNo;
    _address = address;
    _city = city;
    _pincode = pincode;
    _status = status;
    _acType = acType;
    _jobType = jobType;
    _contractPeriod = contractPeriod;
    _serviceType = serviceType;
    _date = date;
    _amount = amount;
    _assignedTo = assignedTo;
    _remarks = remarks;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
    _startDate = startDate;
    _endDate = endDate;
}

  HistoryData.fromJson(dynamic json) {
    _jobId = json['job_id'];
    _name = json['name'];
    _contactNo = json['contact_no'];
    _address = json['address'];
    _city = json['city'];
    _pincode = json['pincode'];
    _status = json['status'];
    _acType = json['ac_type'];
    _jobType = json['job_type'];
    _contractPeriod = json['contract_period'];
    _serviceType = json['service_type'];
    _date = json['date'];
    _amount = json['amount'];
    _assignedTo = json['assigned_to'];
    _remarks = json['remarks'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
    _startDate = json['start_date'];
    _endDate = json['end_date'];
  }
  String? _jobId;
  String? _name;
  String? _contactNo;
  String? _address;
  String? _city;
  String? _pincode;
  String? _status;
  String? _acType;
  String? _jobType;
  String? _contractPeriod;
  String? _serviceType;
  String? _date;
  String? _amount;
  String? _assignedTo;
  String? _remarks;
  String? _createdAt;
  String? _updatedAt;
  dynamic _deletedAt;
  String? _startDate;
  String? _endDate;
HistoryData copyWith({  String? jobId,
  String? name,
  String? contactNo,
  String? address,
  String? city,
  String? pincode,
  String? status,
  String? acType,
  String? jobType,
  String? contractPeriod,
  String? serviceType,
  String? date,
  String? amount,
  String? assignedTo,
  String? remarks,
  String? createdAt,
  String? updatedAt,
  dynamic deletedAt,
  String? startDate,
  String? endDate,
}) => HistoryData(  jobId: jobId ?? _jobId,
  name: name ?? _name,
  contactNo: contactNo ?? _contactNo,
  address: address ?? _address,
  city: city ?? _city,
  pincode: pincode ?? _pincode,
  status: status ?? _status,
  acType: acType ?? _acType,
  jobType: jobType ?? _jobType,
  contractPeriod: contractPeriod ?? _contractPeriod,
  serviceType: serviceType ?? _serviceType,
  date: date ?? _date,
  amount: amount ?? _amount,
  assignedTo: assignedTo ?? _assignedTo,
  remarks: remarks ?? _remarks,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deletedAt: deletedAt ?? _deletedAt,
  startDate: startDate ?? _startDate,
  endDate: endDate ?? _endDate,
);
  String? get jobId => _jobId;
  String? get name => _name;
  String? get contactNo => _contactNo;
  String? get address => _address;
  String? get city => _city;
  String? get pincode => _pincode;
  String? get status => _status;
  String? get acType => _acType;
  String? get jobType => _jobType;
  String? get contractPeriod => _contractPeriod;
  String? get serviceType => _serviceType;
  String? get date => _date;
  String? get amount => _amount;
  String? get assignedTo => _assignedTo;
  String? get remarks => _remarks;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  dynamic get deletedAt => _deletedAt;
  String? get startDate => _startDate;
  String? get endDate => _endDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['job_id'] = _jobId;
    map['name'] = _name;
    map['contact_no'] = _contactNo;
    map['address'] = _address;
    map['city'] = _city;
    map['pincode'] = _pincode;
    map['status'] = _status;
    map['ac_type'] = _acType;
    map['job_type'] = _jobType;
    map['contract_period'] = _contractPeriod;
    map['service_type'] = _serviceType;
    map['date'] = _date;
    map['amount'] = _amount;
    map['assigned_to'] = _assignedTo;
    map['remarks'] = _remarks;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['deleted_at'] = _deletedAt;
    map['start_date'] = _startDate;
    map['end_date'] = _endDate;
    return map;
  }

}