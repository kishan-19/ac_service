import 'dart:convert';
/// success : 1
/// message : "Lead Details Found"
/// data : {"id":"3","name":"Priyanka","contact_no":"9428279638","email":"priyanka@coronation.in","address":"Prahladnagar, Ahmedabad ","city":"Ahmedabad ","state":"Gujarat ","zipcode":"380005","type":"ac_service","priority":"Cold","status":"1","remarks":"new lead add","assigned_to":"","created_at":"1768974987","updated_at":"","deleted_at":"","status_history":[{"LSH_id":"5","lead_id":"3","status_id":"1","lead_stage":"Hot","timestamp":"1768974987","next_followup_date":"","next_followup_time":"","followup_comments":""}]}

LeadDetailResponseModel leadDetailResponseModelFromJson(String str) => LeadDetailResponseModel.fromJson(json.decode(str));
String leadDetailResponseModelToJson(LeadDetailResponseModel data) => json.encode(data.toJson());
class LeadDetailResponseModel {
  LeadDetailResponseModel({
      num? success, 
      String? message, 
      LeadDetailData? leadDetailData,}){
    _success = success;
    _message = message;
    _leadDetailData = leadDetailData;
}

  LeadDetailResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _leadDetailData = json['data'] != null ? LeadDetailData.fromJson(json['data']) : null;
  }
  num? _success;
  String? _message;
  LeadDetailData? _leadDetailData;
LeadDetailResponseModel copyWith({  num? success,
  String? message,
  LeadDetailData? leadDetailData,
}) => LeadDetailResponseModel(  success: success ?? _success,
  message: message ?? _message,
  leadDetailData: leadDetailData ?? _leadDetailData,
);
  num? get success => _success;
  String? get message => _message;
  LeadDetailData? get leadDetailData => _leadDetailData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_leadDetailData != null) {
      map['data'] = _leadDetailData?.toJson();
    }
    return map;
  }

}

/// id : "3"
/// name : "Priyanka"
/// contact_no : "9428279638"
/// email : "priyanka@coronation.in"
/// address : "Prahladnagar, Ahmedabad "
/// city : "Ahmedabad "
/// state : "Gujarat "
/// zipcode : "380005"
/// type : "ac_service"
/// priority : "Cold"
/// status : "1"
/// remarks : "new lead add"
/// assigned_to : ""
/// created_at : "1768974987"
/// updated_at : ""
/// deleted_at : ""
/// status_history : [{"LSH_id":"5","lead_id":"3","status_id":"1","lead_stage":"Hot","timestamp":"1768974987","next_followup_date":"","next_followup_time":"","followup_comments":""}]

LeadDetailData leadDetailDataFromJson(String str) => LeadDetailData.fromJson(json.decode(str));
String leadDetailDataToJson(LeadDetailData data) => json.encode(data.toJson());
class LeadDetailData {
  LeadDetailData({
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

  LeadDetailData.fromJson(dynamic json) {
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
LeadDetailData copyWith({  String? id,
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
}) => LeadDetailData(  id: id ?? _id,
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

  set status(String? value) {
    _status = value;
  }

  set priority(String? value) {
    _priority = value;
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

/// LSH_id : "5"
/// lead_id : "3"
/// status_id : "1"
/// lead_stage : "Hot"
/// timestamp : "1768974987"
/// next_followup_date : ""
/// next_followup_time : ""
/// followup_comments : ""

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
      String? followupComments,}){
    _lSHId = lSHId;
    _leadId = leadId;
    _statusId = statusId;
    _leadStage = leadStage;
    _timestamp = timestamp;
    _nextFollowupDate = nextFollowupDate;
    _nextFollowupTime = nextFollowupTime;
    _followupComments = followupComments;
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
  }
  String? _lSHId;
  String? _leadId;
  String? _statusId;
  String? _leadStage;
  String? _timestamp;
  String? _nextFollowupDate;
  String? _nextFollowupTime;
  String? _followupComments;
StatusHistory copyWith({  String? lSHId,
  String? leadId,
  String? statusId,
  String? leadStage,
  String? timestamp,
  String? nextFollowupDate,
  String? nextFollowupTime,
  String? followupComments,
}) => StatusHistory(  lSHId: lSHId ?? _lSHId,
  leadId: leadId ?? _leadId,
  statusId: statusId ?? _statusId,
  leadStage: leadStage ?? _leadStage,
  timestamp: timestamp ?? _timestamp,
  nextFollowupDate: nextFollowupDate ?? _nextFollowupDate,
  nextFollowupTime: nextFollowupTime ?? _nextFollowupTime,
  followupComments: followupComments ?? _followupComments,
);
  String? get lSHId => _lSHId;
  String? get leadId => _leadId;
  String? get statusId => _statusId;
  String? get leadStage => _leadStage;
  String? get timestamp => _timestamp;
  String? get nextFollowupDate => _nextFollowupDate;
  String? get nextFollowupTime => _nextFollowupTime;
  String? get followupComments => _followupComments;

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
    return map;
  }

}