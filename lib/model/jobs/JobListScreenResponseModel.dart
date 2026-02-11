import 'dart:convert';
/// success : 1
/// message : "Job List Found"
/// total_records : "2"
/// jobList : [{"job_id":"2","name":"jay bhsi","contact_no":"3698523588","address":"Pinnacle Park ","city":"ahemdabad ","pincode":"363655","status":"Pending","ac_type":"Ductless Mini-Split","job_type":"Single","contract_period":"","service_type":"Test Service","date":"1768867200","amount":"36000","assigned_to":"","remarks":"test","created_at":"12-Jan-2026","updated_at":"12-Jan-2026","deleted_at":"","service_type_name":"","technician_name":"","total_paid":"0","payment_status":"Pending","payment_history":[{"id":"2","job_id":"1","mode":"cash","amount":"1000","remarks":"test","date":"12-Jan-2026"}]},{"job_id":"1","name":"Gas Refilling update","contact_no":"8160999033","address":"Salt Pixels","city":"Ahmedabad","pincode":"382424","status":"In Progress","ac_type":"split","job_type":"contract","contract_period":"12 months","service_type":"regular","date":"1736636400","amount":"11999","assigned_to":"","remarks":"this is for the testing","created_at":"1768213492","updated_at":"1768213520","deleted_at":"","service_type_name":"","technician_name":"","total_paid":"1000","payment_status":"Partially Paid"}]

JobListScreenResponseModel jobListScreenResponseModelFromJson(String str) => JobListScreenResponseModel.fromJson(json.decode(str));
String jobListScreenResponseModelToJson(JobListScreenResponseModel data) => json.encode(data.toJson());
class JobListScreenResponseModel {
  JobListScreenResponseModel({
      num? success, 
      String? message, 
      String? totalRecords, 
      List<JobList>? jobList,}){
    _success = success;
    _message = message;
    _totalRecords = totalRecords;
    _jobList = jobList;
}

  JobListScreenResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _totalRecords = json['total_records'];
    if (json['data'] != null) {
      _jobList = [];
      json['data'].forEach((v) {
        _jobList?.add(JobList.fromJson(v));
      });
    }
  }
  num? _success;
  String? _message;
  String? _totalRecords;
  List<JobList>? _jobList;
JobListScreenResponseModel copyWith({  num? success,
  String? message,
  String? totalRecords,
  List<JobList>? jobList,
}) => JobListScreenResponseModel(  success: success ?? _success,
  message: message ?? _message,
  totalRecords: totalRecords ?? _totalRecords,
  jobList: jobList ?? _jobList,
);
  num? get success => _success;
  String? get message => _message;
  String? get totalRecords => _totalRecords;
  List<JobList>? get jobList => _jobList;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    map['total_records'] = _totalRecords;
    if (_jobList != null) {
      map['data'] = _jobList?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// job_id : "2"
/// name : "jay bhsi"
/// contact_no : "3698523588"
/// address : "Pinnacle Park "
/// city : "ahemdabad "
/// pincode : "363655"
/// status : "Pending"
/// ac_type : "Ductless Mini-Split"
/// job_type : "Single"
/// contract_period : ""
/// service_type : "Test Service"
/// date : "1768867200"
/// amount : "36000"
/// assigned_to : ""
/// remarks : "test"
/// created_at : "12-Jan-2026"
/// updated_at : "12-Jan-2026"
/// deleted_at : ""
/// service_type_name : ""
/// technician_name : ""
/// total_paid : "0"
/// payment_status : "Pending"
/// payment_history : [{"id":"2","job_id":"1","mode":"cash","amount":"1000","remarks":"test","date":"12-Jan-2026"}]

JobList jobListFromJson(String str) => JobList.fromJson(json.decode(str));
String jobListToJson(JobList data) => json.encode(data.toJson());
class JobList {
  JobList({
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
      String? deletedAt, 
      String? serviceTypeName, 
      String? technicianName, 
      String? totalPaid, 
      String? paymentStatus,
    List<Variations>? variations,
    List<PaymentHistory>? paymentHistory,}){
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
    _serviceTypeName = serviceTypeName;
    _technicianName = technicianName;
    _totalPaid = totalPaid;
    _paymentStatus = paymentStatus;
    _variations = variations;
    _paymentHistory = paymentHistory;
}

  JobList.fromJson(dynamic json) {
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
    _serviceTypeName = json['service_type_name'];
    _technicianName = json['technician_name'];
    _totalPaid = json['total_paid'];
    _paymentStatus = json['payment_status'];
    if (json['payment_history'] != null) {
      _paymentHistory = [];
      json['payment_history'].forEach((v) {
        _paymentHistory?.add(PaymentHistory.fromJson(v));
      });
    }
    if (json['variations'] != null) {
      _variations = [];
      json['variations'].forEach((v) {
        _variations?.add(Variations.fromJson(v));
      });
    }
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
  String? _deletedAt;
  String? _serviceTypeName;
  String? _technicianName;
  String? _totalPaid;
  String? _paymentStatus;
  List<Variations>? _variations;
  List<PaymentHistory>? _paymentHistory;
JobList copyWith({  String? jobId,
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
  String? deletedAt,
  String? serviceTypeName,
  String? technicianName,
  String? totalPaid,
  String? paymentStatus,
  List<Variations>? variations,
  List<PaymentHistory>? paymentHistory,
}) => JobList(  jobId: jobId ?? _jobId,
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
  serviceTypeName: serviceTypeName ?? _serviceTypeName,
  technicianName: technicianName ?? _technicianName,
  totalPaid: totalPaid ?? _totalPaid,
  paymentStatus: paymentStatus ?? _paymentStatus,
  variations: variations ?? _variations,
  paymentHistory: paymentHistory ?? _paymentHistory,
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
  String? get deletedAt => _deletedAt;
  String? get serviceTypeName => _serviceTypeName;
  String? get technicianName => _technicianName;
  String? get totalPaid => _totalPaid;
  String? get paymentStatus => _paymentStatus;
  List<Variations>? get variations => _variations;
  List<PaymentHistory>? get paymentHistory => _paymentHistory;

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
    map['service_type_name'] = _serviceTypeName;
    map['technician_name'] = _technicianName;
    map['total_paid'] = _totalPaid;
    map['payment_status'] = _paymentStatus;
    if (_paymentHistory != null) {
      map['payment_history'] = _paymentHistory?.map((v) => v.toJson()).toList();
    }
    if (_variations != null) {
      map['variations'] = _variations?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : "2"
/// job_id : "1"
/// mode : "cash"
/// amount : "1000"
/// remarks : "test"
/// date : "12-Jan-2026"

PaymentHistory paymentHistoryFromJson(String str) => PaymentHistory.fromJson(json.decode(str));
String paymentHistoryToJson(PaymentHistory data) => json.encode(data.toJson());
class PaymentHistory {
  PaymentHistory({
      String? id, 
      String? jobId, 
      String? mode, 
      String? amount, 
      String? remarks, 
      String? date,}){
    _id = id;
    _jobId = jobId;
    _mode = mode;
    _amount = amount;
    _remarks = remarks;
    _date = date;
}

  PaymentHistory.fromJson(dynamic json) {
    _id = json['id'];
    _jobId = json['job_id'];
    _mode = json['mode'];
    _amount = json['amount'];
    _remarks = json['remarks'];
    _date = json['date'];
  }
  String? _id;
  String? _jobId;
  String? _mode;
  String? _amount;
  String? _remarks;
  String? _date;
PaymentHistory copyWith({  String? id,
  String? jobId,
  String? mode,
  String? amount,
  String? remarks,
  String? date,
}) => PaymentHistory(  id: id ?? _id,
  jobId: jobId ?? _jobId,
  mode: mode ?? _mode,
  amount: amount ?? _amount,
  remarks: remarks ?? _remarks,
  date: date ?? _date,
);
  String? get id => _id;
  String? get jobId => _jobId;
  String? get mode => _mode;
  String? get amount => _amount;
  String? get remarks => _remarks;
  String? get date => _date;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['job_id'] = _jobId;
    map['mode'] = _mode;
    map['amount'] = _amount;
    map['remarks'] = _remarks;
    map['date'] = _date;
    return map;
  }

}
Variations variationsFromJson(String str) => Variations.fromJson(json.decode(str));
String variationsToJson(Variations data) => json.encode(data.toJson());
class Variations {
  Variations({
    String? id,
    String? jobId,
    dynamic variation,
    dynamic location,
    dynamic complains,
    String? createdAt,}){
    _id = id;
    _jobId = jobId;
    _variation = variation;
    _location = location;
    _complains = complains;
    _createdAt = createdAt;
  }

  Variations.fromJson(dynamic json) {
    _id = json['id'];
    _jobId = json['job_id'];
    _variation = json['variation'];
    _location = json['location'];
    _complains = json['complains'];
    _createdAt = json['created_at'];
  }
  String? _id;
  String? _jobId;
  dynamic? _variation;
  dynamic _location;
  dynamic _complains;
  String? _createdAt;
  Variations copyWith({  String? id,
    String? jobId,
    dynamic? variation,
    dynamic location,
    dynamic complains,
    String? createdAt,
  }) => Variations(  id: id ?? _id,
    jobId: jobId ?? _jobId,
    variation: variation ?? _variation,
    location: location ?? _location,
    complains: complains ?? _complains,
    createdAt: createdAt ?? _createdAt,
  );
  String? get id => _id;
  String? get jobId => _jobId;
  dynamic? get variation => _variation;
  dynamic get location => _location;
  dynamic get complains => _complains;
  String? get createdAt => _createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['job_id'] = _jobId;
    map['variation'] = _variation;
    map['location'] = _location;
    map['complains'] = _complains;
    map['created_at'] = _createdAt;
    return map;
  }

}