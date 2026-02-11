import 'dart:convert';
/// success : 1
/// message : "Lead List Found"
/// total_records : "1"
/// data : [{"id":"1","name":"Jeet Patel","contact_no":"7894561232","email":"jeet@coronation.in","address":"901, Salt Pixels, Pinnacle Business Park","city":"Ahmedabad","state":"Gujarat","zipcode":"382424","type":"ac_service ","priority":"Hot","status":"1","remarks":"This is for the testing of leads update","assigned_to":"","created_at":"17-Jan-2026","updated_at":"17-Jan-2026","deleted_at":"","status_history":[{"LSH_id":"3","lead_id":"1","status_id":"1","lead_stage":"Hot","timestamp":"1768651915","next_followup_date":"","next_followup_time":"","followup_comments":"","status":"New"}]}]

LeadListResponseModel leadListResponseModelFromJson(String str) => LeadListResponseModel.fromJson(json.decode(str));
String leadListResponseModelToJson(LeadListResponseModel data) => json.encode(data.toJson());
class LeadListResponseModel {
  LeadListResponseModel({
      num? success, 
      String? message, 
      String? totalRecords, 
      List<LeadListData>? leadListData,}){
    _success = success;
    _message = message;
    _totalRecords = totalRecords;
    _leadListData = leadListData;
}

  LeadListResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _totalRecords = json['total_records'];
    if (json['data'] != null) {
      _leadListData = [];
      json['data'].forEach((v) {
        _leadListData?.add(LeadListData.fromJson(v));
      });
    }
  }
  num? _success;
  String? _message;
  String? _totalRecords;
  List<LeadListData>? _leadListData;
LeadListResponseModel copyWith({  num? success,
  String? message,
  String? totalRecords,
  List<LeadListData>? leadListData,
}) => LeadListResponseModel(  success: success ?? _success,
  message: message ?? _message,
  totalRecords: totalRecords ?? _totalRecords,
  leadListData: leadListData ?? _leadListData,
);
  num? get success => _success;
  String? get message => _message;
  String? get totalRecords => _totalRecords;
  List<LeadListData>? get leadListData => _leadListData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    map['total_records'] = _totalRecords;
    if (_leadListData != null) {
      map['data'] = _leadListData?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : "1"
/// name : "Jeet Patel"
/// contact_no : "7894561232"
/// email : "jeet@coronation.in"
/// address : "901, Salt Pixels, Pinnacle Business Park"
/// city : "Ahmedabad"
/// state : "Gujarat"
/// zipcode : "382424"
/// type : "ac_service "
/// priority : "Hot"
/// status : "1"
/// remarks : "This is for the testing of leads update"
/// assigned_to : ""
/// created_at : "17-Jan-2026"
/// updated_at : "17-Jan-2026"
/// deleted_at : ""
/// status_history : [{"LSH_id":"3","lead_id":"1","status_id":"1","lead_stage":"Hot","timestamp":"1768651915","next_followup_date":"","next_followup_time":"","followup_comments":"","status":"New"}]

LeadListData leadListDataFromJson(String str) => LeadListData.fromJson(json.decode(str));
String leadListDataToJson(LeadListData data) => json.encode(data.toJson());
class LeadListData {
  LeadListData({
      String? id, 
      String? name, 
      String? contactNo, 
      String? email, 
      String? address, 
      String? city, 
      String? state, 
      String? zipcode, 
      String? type, 
      String? priority, 
      String? status, 
      String? remarks, 
      String? assignedTo, 
      String? createdAt, 
      String? updatedAt, 
      String? deletedAt, 
      List<StatusHistory>? statusHistory,}){
    _id = id;
    _name = name;
    _contactNo = contactNo;
    _email = email;
    _address = address;
    _city = city;
    _state = state;
    _zipcode = zipcode;
    _type = type;
    _priority = priority;
    _status = status;
    _remarks = remarks;
    _assignedTo = assignedTo;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
    _statusHistory = statusHistory;
}

  LeadListData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _contactNo = json['contact_no'];
    _email = json['email'];
    _address = json['address'];
    _city = json['city'];
    _state = json['state'];
    _zipcode = json['zipcode'];
    _type = json['type'];
    _priority = json['priority'];
    _status = json['status'];
    _remarks = json['remarks'];
    _assignedTo = json['assigned_to'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
    if (json['status_history'] != null) {
      _statusHistory = [];
      json['status_history'].forEach((v) {
        _statusHistory?.add(StatusHistory.fromJson(v));
      });
    }
  }
  String? _id;
  String? _name;
  String? _contactNo;
  String? _email;
  String? _address;
  String? _city;
  String? _state;
  String? _zipcode;
  String? _type;
  String? _priority;
  String? _status;
  String? _remarks;
  String? _assignedTo;
  String? _createdAt;
  String? _updatedAt;
  String? _deletedAt;
  List<StatusHistory>? _statusHistory;
LeadListData copyWith({  String? id,
  String? name,
  String? contactNo,
  String? email,
  String? address,
  String? city,
  String? state,
  String? zipcode,
  String? type,
  String? priority,
  String? status,
  String? remarks,
  String? assignedTo,
  String? createdAt,
  String? updatedAt,
  String? deletedAt,
  List<StatusHistory>? statusHistory,
}) => LeadListData(  id: id ?? _id,
  name: name ?? _name,
  contactNo: contactNo ?? _contactNo,
  email: email ?? _email,
  address: address ?? _address,
  city: city ?? _city,
  state: state ?? _state,
  zipcode: zipcode ?? _zipcode,
  type: type ?? _type,
  priority: priority ?? _priority,
  status: status ?? _status,
  remarks: remarks ?? _remarks,
  assignedTo: assignedTo ?? _assignedTo,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deletedAt: deletedAt ?? _deletedAt,
  statusHistory: statusHistory ?? _statusHistory,
);
  String? get id => _id;
  String? get name => _name;
  String? get contactNo => _contactNo;
  String? get email => _email;
  String? get address => _address;
  String? get city => _city;
  String? get state => _state;
  String? get zipcode => _zipcode;
  String? get type => _type;
  String? get priority => _priority;
  String? get status => _status;
  String? get remarks => _remarks;
  String? get assignedTo => _assignedTo;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get deletedAt => _deletedAt;
  List<StatusHistory>? get statusHistory => _statusHistory;

  set priority(String? value) {
    _priority = value;
  }

  set status(String? value) {
    _status = value;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['contact_no'] = _contactNo;
    map['email'] = _email;
    map['address'] = _address;
    map['city'] = _city;
    map['state'] = _state;
    map['zipcode'] = _zipcode;
    map['type'] = _type;
    map['priority'] = _priority;
    map['status'] = _status;
    map['remarks'] = _remarks;
    map['assigned_to'] = _assignedTo;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['deleted_at'] = _deletedAt;
    if (_statusHistory != null) {
      map['status_history'] = _statusHistory?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// LSH_id : "3"
/// lead_id : "1"
/// status_id : "1"
/// lead_stage : "Hot"
/// timestamp : "1768651915"
/// next_followup_date : ""
/// next_followup_time : ""
/// followup_comments : ""
/// status : "New"

StatusHistory statusHistoryFromJson(String str) => StatusHistory.fromJson(json.decode(str));
String statusHistoryToJson(StatusHistory data) => json.encode(data.toJson());
class StatusHistory {
  StatusHistory({
      String? lSHId, 
      String? leadId, 
      String? statusId, 
      String? leadStage, 
      String? timestamp, 
      String? nextFollowupDate, 
      String? nextFollowupTime, 
      String? followupComments, 
      String? status,}){
    _lSHId = lSHId;
    _leadId = leadId;
    _statusId = statusId;
    _leadStage = leadStage;
    _timestamp = timestamp;
    _nextFollowupDate = nextFollowupDate;
    _nextFollowupTime = nextFollowupTime;
    _followupComments = followupComments;
    _status = status;
}

  StatusHistory.fromJson(dynamic json) {
    _lSHId = json['LSH_id'];
    _leadId = json['lead_id'];
    _statusId = json['status_id'];
    _leadStage = json['lead_stage'];
    _timestamp = json['timestamp'];
    _nextFollowupDate = json['next_followup_date'];
    _nextFollowupTime = json['next_followup_time'];
    _followupComments = json['followup_comments'];
    _status = json['status'];
  }
  String? _lSHId;
  String? _leadId;
  String? _statusId;
  String? _leadStage;
  String? _timestamp;
  String? _nextFollowupDate;
  String? _nextFollowupTime;
  String? _followupComments;
  String? _status;
StatusHistory copyWith({  String? lSHId,
  String? leadId,
  String? statusId,
  String? leadStage,
  String? timestamp,
  String? nextFollowupDate,
  String? nextFollowupTime,
  String? followupComments,
  String? status,
}) => StatusHistory(  lSHId: lSHId ?? _lSHId,
  leadId: leadId ?? _leadId,
  statusId: statusId ?? _statusId,
  leadStage: leadStage ?? _leadStage,
  timestamp: timestamp ?? _timestamp,
  nextFollowupDate: nextFollowupDate ?? _nextFollowupDate,
  nextFollowupTime: nextFollowupTime ?? _nextFollowupTime,
  followupComments: followupComments ?? _followupComments,
  status: status ?? _status,
);
  String? get lSHId => _lSHId;
  String? get leadId => _leadId;
  String? get statusId => _statusId;
  String? get leadStage => _leadStage;
  String? get timestamp => _timestamp;
  String? get nextFollowupDate => _nextFollowupDate;
  String? get nextFollowupTime => _nextFollowupTime;
  String? get followupComments => _followupComments;
  String? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['LSH_id'] = _lSHId;
    map['lead_id'] = _leadId;
    map['status_id'] = _statusId;
    map['lead_stage'] = _leadStage;
    map['timestamp'] = _timestamp;
    map['next_followup_date'] = _nextFollowupDate;
    map['next_followup_time'] = _nextFollowupTime;
    map['followup_comments'] = _followupComments;
    map['status'] = _status;
    return map;
  }

}