import 'dart:convert';
/// success : 1
/// message : "Jobs Details Found"
/// jobData : {"job_id":"1","name":"Gas Refilling update","contact_no":"8160999033","address":"Salt Pixels","city":"Ahmedabad","pincode":"382424","status":"In Progress","ac_type":"split","job_type":"contract","contract_period":"12 months","service_type":"AC Repair","date":"12-01-2026","amount":"11999","assigned_to":"2","remarks":"this is for the testing","created_at":"1768213492","updated_at":"1768298462","deleted_at":"","total_paid":"11999","payment_status":"Paid","technician_details":{"tech_id":"2","name":"Vasant","company_name":"Cool Services","contact_number":"7802943991","email":"vasant@coronation.in","area":"Chandkheda","city":"Ahmedabad","state":"Gujarat","pincode":"382424","service":"Test Service","experience":"3","is_active":"1","profile_picture":null,"created_at":"1768904248","updated_at":null,"deleted_at":null},"payment_history":[{"id":"2","job_id":"1","mode":"cash","amount":"1000","remarks":"test","date":"12-Jan-2026"},{"id":"12","job_id":"1","mode":"Cash","amount":"100","remarks":null,"date":"22-Jan-2026"},{"id":"19","job_id":"1","mode":"Online","amount":"1999","remarks":null,"date":"23-Jan-2026"},{"id":"20","job_id":"1","mode":"Cash","amount":"1000","remarks":null,"date":"23-Jan-2026"},{"id":"21","job_id":"1","mode":"Cash","amount":"7900","remarks":null,"date":"23-Jan-2026"}],"job_requests":[{"id":"10","job_id":"1","start_date":"11-01-2026","end_date":"20-01-2026","remark":"testing variation","end_job_remark":null,"customer_signature":"","technician_signature":"","created_at":"1768225634"},{"id":"11","job_id":"1","start_date":"20-01-2026","end_date":"20-01-2026","remark":null,"end_job_remark":null,"customer_signature":"","technician_signature":"","created_at":"1768902481"},{"id":"12","job_id":"1","start_date":"20-01-2026","end_date":"20-01-2026","remark":null,"end_job_remark":null,"customer_signature":"","technician_signature":"","created_at":"1768902752"}],"variations":[{"id":"19","job_id":"1","variation":"1","location":null,"complains":null,"created_at":"1768225634"},{"id":"20","job_id":"1","variation":"2","location":null,"complains":null,"created_at":"1768225634"}],"media":{"start_job":[{"id":"3","job_id":"1","type":"start_job","image":"file_1768225634_967.jpg","created_at":"1768225634","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768225634_967.jpg"},{"id":"4","job_id":"1","type":"start_job","image":"file_1768225634_192.jpeg","created_at":"1768225634","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768225634_192.jpeg"}],"end_job":[{"id":"5","job_id":"1","type":"end_job","image":"file_1768902481_482.jpg","created_at":"1768902481","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768902481_482.jpg"}]}}

JobDetailsResponseModel jobDetailsResponseModelFromJson(String str) => JobDetailsResponseModel.fromJson(json.decode(str));
String jobDetailsResponseModelToJson(JobDetailsResponseModel data) => json.encode(data.toJson());
class JobDetailsResponseModel {
  JobDetailsResponseModel({
      num? success, 
      String? message, 
      JobData? jobData,}){
    _success = success;
    _message = message;
    _jobData = jobData;
}

  JobDetailsResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _jobData = json['data'] != null ? JobData.fromJson(json['data']) : null;
  }
  num? _success;
  String? _message;
  JobData? _jobData;
JobDetailsResponseModel copyWith({  num? success,
  String? message,
  JobData? jobData,
}) => JobDetailsResponseModel(  success: success ?? _success,
  message: message ?? _message,
  jobData: jobData ?? _jobData,
);
  num? get success => _success;
  String? get message => _message;
  JobData? get jobData => _jobData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_jobData != null) {
      map['data'] = _jobData?.toJson();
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
/// date : "12-01-2026"
/// amount : "11999"
/// assigned_to : "2"
/// remarks : "this is for the testing"
/// created_at : "1768213492"
/// updated_at : "1768298462"
/// deleted_at : ""
/// total_paid : "11999"
/// payment_status : "Paid"
/// technician_details : {"tech_id":"2","name":"Vasant","company_name":"Cool Services","contact_number":"7802943991","email":"vasant@coronation.in","area":"Chandkheda","city":"Ahmedabad","state":"Gujarat","pincode":"382424","service":"Test Service","experience":"3","is_active":"1","profile_picture":null,"created_at":"1768904248","updated_at":null,"deleted_at":null}
/// payment_history : [{"id":"2","job_id":"1","mode":"cash","amount":"1000","remarks":"test","date":"12-Jan-2026"},{"id":"12","job_id":"1","mode":"Cash","amount":"100","remarks":null,"date":"22-Jan-2026"},{"id":"19","job_id":"1","mode":"Online","amount":"1999","remarks":null,"date":"23-Jan-2026"},{"id":"20","job_id":"1","mode":"Cash","amount":"1000","remarks":null,"date":"23-Jan-2026"},{"id":"21","job_id":"1","mode":"Cash","amount":"7900","remarks":null,"date":"23-Jan-2026"}]
/// job_requests : [{"id":"10","job_id":"1","start_date":"11-01-2026","end_date":"20-01-2026","remark":"testing variation","end_job_remark":null,"customer_signature":"","technician_signature":"","created_at":"1768225634"},{"id":"11","job_id":"1","start_date":"20-01-2026","end_date":"20-01-2026","remark":null,"end_job_remark":null,"customer_signature":"","technician_signature":"","created_at":"1768902481"},{"id":"12","job_id":"1","start_date":"20-01-2026","end_date":"20-01-2026","remark":null,"end_job_remark":null,"customer_signature":"","technician_signature":"","created_at":"1768902752"}]
/// variations : [{"id":"19","job_id":"1","variation":"1","location":null,"complains":null,"created_at":"1768225634"},{"id":"20","job_id":"1","variation":"2","location":null,"complains":null,"created_at":"1768225634"}]
/// media : {"start_job":[{"id":"3","job_id":"1","type":"start_job","image":"file_1768225634_967.jpg","created_at":"1768225634","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768225634_967.jpg"},{"id":"4","job_id":"1","type":"start_job","image":"file_1768225634_192.jpeg","created_at":"1768225634","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768225634_192.jpeg"}],"end_job":[{"id":"5","job_id":"1","type":"end_job","image":"file_1768902481_482.jpg","created_at":"1768902481","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768902481_482.jpg"}]}

JobData jobDataFromJson(String str) => JobData.fromJson(json.decode(str));
String jobDataToJson(JobData data) => json.encode(data.toJson());
class JobData {
  JobData({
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
      String? totalPaid, 
      String? paymentStatus, 
      TechnicianDetails? technicianDetails, 
      List<PaymentHistory>? paymentHistory, 
      List<JobRequests>? jobRequests, 
      List<Variations>? variations, 
      Media? media,}){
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
    _totalPaid = totalPaid;
    _paymentStatus = paymentStatus;
    _technicianDetails = technicianDetails;
    _paymentHistory = paymentHistory;
    _jobRequests = jobRequests;
    _variations = variations;
    _media = media;
}

  JobData.fromJson(dynamic json) {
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
    _totalPaid = json['total_paid'];
    _paymentStatus = json['payment_status'];
    _technicianDetails = json['technician_details'] != null ? TechnicianDetails.fromJson(json['technician_details']) : null;
    if (json['payment_history'] != null) {
      _paymentHistory = [];
      json['payment_history'].forEach((v) {
        _paymentHistory?.add(PaymentHistory.fromJson(v));
      });
    }
    if (json['job_requests'] != null) {
      _jobRequests = [];
      json['job_requests'].forEach((v) {
        _jobRequests?.add(JobRequests.fromJson(v));
      });
    }
    if (json['variations'] != null) {
      _variations = [];
      json['variations'].forEach((v) {
        _variations?.add(Variations.fromJson(v));
      });
    }
    _media = json['media'] != null ? Media.fromJson(json['media']) : null;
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
  String? _totalPaid;
  String? _paymentStatus;
  TechnicianDetails? _technicianDetails;
  List<PaymentHistory>? _paymentHistory;
  List<JobRequests>? _jobRequests;
  List<Variations>? _variations;
  Media? _media;
JobData copyWith({  String? jobId,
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
  String? totalPaid,
  String? paymentStatus,
  TechnicianDetails? technicianDetails,
  List<PaymentHistory>? paymentHistory,
  List<JobRequests>? jobRequests,
  List<Variations>? variations,
  Media? media,
}) => JobData(  jobId: jobId ?? _jobId,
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
  totalPaid: totalPaid ?? _totalPaid,
  paymentStatus: paymentStatus ?? _paymentStatus,
  technicianDetails: technicianDetails ?? _technicianDetails,
  paymentHistory: paymentHistory ?? _paymentHistory,
  jobRequests: jobRequests ?? _jobRequests,
  variations: variations ?? _variations,
  media: media ?? _media,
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
  String? get totalPaid => _totalPaid;
  String? get paymentStatus => _paymentStatus;
  TechnicianDetails? get technicianDetails => _technicianDetails;
  List<PaymentHistory>? get paymentHistory => _paymentHistory;
  List<JobRequests>? get jobRequests => _jobRequests;
  List<Variations>? get variations => _variations;
  Media? get media => _media;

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
    map['total_paid'] = _totalPaid;
    map['payment_status'] = _paymentStatus;
    if (_technicianDetails != null) {
      map['technician_details'] = _technicianDetails?.toJson();
    }
    if (_paymentHistory != null) {
      map['payment_history'] = _paymentHistory?.map((v) => v.toJson()).toList();
    }
    if (_jobRequests != null) {
      map['job_requests'] = _jobRequests?.map((v) => v.toJson()).toList();
    }
    if (_variations != null) {
      map['variations'] = _variations?.map((v) => v.toJson()).toList();
    }
    if (_media != null) {
      map['media'] = _media?.toJson();
    }
    return map;
  }

}

/// start_job : [{"id":"3","job_id":"1","type":"start_job","image":"file_1768225634_967.jpg","created_at":"1768225634","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768225634_967.jpg"},{"id":"4","job_id":"1","type":"start_job","image":"file_1768225634_192.jpeg","created_at":"1768225634","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768225634_192.jpeg"}]
/// end_job : [{"id":"5","job_id":"1","type":"end_job","image":"file_1768902481_482.jpg","created_at":"1768902481","url":"http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768902481_482.jpg"}]

Media mediaFromJson(String str) => Media.fromJson(json.decode(str));
String mediaToJson(Media data) => json.encode(data.toJson());
class Media {
  Media({
      List<StartJob>? startJob, 
      List<EndJob>? endJob,}){
    _startJob = startJob;
    _endJob = endJob;
}

  Media.fromJson(dynamic json) {
    if (json['start_job'] != null) {
      _startJob = [];
      json['start_job'].forEach((v) {
        _startJob?.add(StartJob.fromJson(v));
      });
    }
    if (json['end_job'] != null) {
      _endJob = [];
      json['end_job'].forEach((v) {
        _endJob?.add(EndJob.fromJson(v));
      });
    }
  }
  List<StartJob>? _startJob;
  List<EndJob>? _endJob;
Media copyWith({  List<StartJob>? startJob,
  List<EndJob>? endJob,
}) => Media(  startJob: startJob ?? _startJob,
  endJob: endJob ?? _endJob,
);
  List<StartJob>? get startJob => _startJob;
  List<EndJob>? get endJob => _endJob;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_startJob != null) {
      map['start_job'] = _startJob?.map((v) => v.toJson()).toList();
    }
    if (_endJob != null) {
      map['end_job'] = _endJob?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : "5"
/// job_id : "1"
/// type : "end_job"
/// image : "file_1768902481_482.jpg"
/// created_at : "1768902481"
/// url : "http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768902481_482.jpg"

EndJob endJobFromJson(String str) => EndJob.fromJson(json.decode(str));
String endJobToJson(EndJob data) => json.encode(data.toJson());
class EndJob {
  EndJob({
      String? id, 
      String? jobId, 
      String? type, 
      String? image, 
      String? createdAt, 
      String? url,}){
    _id = id;
    _jobId = jobId;
    _type = type;
    _image = image;
    _createdAt = createdAt;
    _url = url;
}

  EndJob.fromJson(dynamic json) {
    _id = json['id'];
    _jobId = json['job_id'];
    _type = json['type'];
    _image = json['image'];
    _createdAt = json['created_at'];
    _url = json['url'];
  }
  String? _id;
  String? _jobId;
  String? _type;
  String? _image;
  String? _createdAt;
  String? _url;
EndJob copyWith({  String? id,
  String? jobId,
  String? type,
  String? image,
  String? createdAt,
  String? url,
}) => EndJob(  id: id ?? _id,
  jobId: jobId ?? _jobId,
  type: type ?? _type,
  image: image ?? _image,
  createdAt: createdAt ?? _createdAt,
  url: url ?? _url,
);
  String? get id => _id;
  String? get jobId => _jobId;
  String? get type => _type;
  String? get image => _image;
  String? get createdAt => _createdAt;
  String? get url => _url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['job_id'] = _jobId;
    map['type'] = _type;
    map['image'] = _image;
    map['created_at'] = _createdAt;
    map['url'] = _url;
    return map;
  }

}

/// id : "3"
/// job_id : "1"
/// type : "start_job"
/// image : "file_1768225634_967.jpg"
/// created_at : "1768225634"
/// url : "http://192.168.29.97/ac_portal/api/assets/uploads/job-requests/file_1768225634_967.jpg"

StartJob startJobFromJson(String str) => StartJob.fromJson(json.decode(str));
String startJobToJson(StartJob data) => json.encode(data.toJson());
class StartJob {
  StartJob({
      String? id, 
      String? jobId, 
      String? type, 
      String? image, 
      String? createdAt, 
      String? url,}){
    _id = id;
    _jobId = jobId;
    _type = type;
    _image = image;
    _createdAt = createdAt;
    _url = url;
}

  StartJob.fromJson(dynamic json) {
    _id = json['id'];
    _jobId = json['job_id'];
    _type = json['type'];
    _image = json['image'];
    _createdAt = json['created_at'];
    _url = json['url'];
  }
  String? _id;
  String? _jobId;
  String? _type;
  String? _image;
  String? _createdAt;
  String? _url;
StartJob copyWith({  String? id,
  String? jobId,
  String? type,
  String? image,
  String? createdAt,
  String? url,
}) => StartJob(  id: id ?? _id,
  jobId: jobId ?? _jobId,
  type: type ?? _type,
  image: image ?? _image,
  createdAt: createdAt ?? _createdAt,
  url: url ?? _url,
);
  String? get id => _id;
  String? get jobId => _jobId;
  String? get type => _type;
  String? get image => _image;
  String? get createdAt => _createdAt;
  String? get url => _url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['job_id'] = _jobId;
    map['type'] = _type;
    map['image'] = _image;
    map['created_at'] = _createdAt;
    map['url'] = _url;
    return map;
  }

}

/// id : "19"
/// job_id : "1"
/// variation : "1"
/// location : null
/// complains : null
/// created_at : "1768225634"

Variations variationsFromJson(String str) => Variations.fromJson(json.decode(str));
String variationsToJson(Variations data) => json.encode(data.toJson());
class Variations {
  Variations({
      String? id, 
      String? jobId, 
      String? variation, 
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
  String? _variation;
  dynamic _location;
  dynamic _complains;
  String? _createdAt;
Variations copyWith({  String? id,
  String? jobId,
  String? variation,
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
  String? get variation => _variation;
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

/// id : "10"
/// job_id : "1"
/// start_date : "11-01-2026"
/// end_date : "20-01-2026"
/// remark : "testing variation"
/// end_job_remark : null
/// customer_signature : ""
/// technician_signature : ""
/// created_at : "1768225634"

JobRequests jobRequestsFromJson(String str) => JobRequests.fromJson(json.decode(str));
String jobRequestsToJson(JobRequests data) => json.encode(data.toJson());
class JobRequests {
  JobRequests({
      String? id, 
      String? jobId, 
      String? startDate, 
      String? endDate, 
      String? remark, 
      dynamic endJobRemark, 
      String? customerSignature, 
      String? technicianSignature, 
      String? createdAt,}){
    _id = id;
    _jobId = jobId;
    _startDate = startDate;
    _endDate = endDate;
    _remark = remark;
    _endJobRemark = endJobRemark;
    _customerSignature = customerSignature;
    _technicianSignature = technicianSignature;
    _createdAt = createdAt;
}

  JobRequests.fromJson(dynamic json) {
    _id = json['id'];
    _jobId = json['job_id'];
    _startDate = json['start_date'];
    _endDate = json['end_date'];
    _remark = json['remark'];
    _endJobRemark = json['end_job_remark'];
    _customerSignature = json['customer_signature'];
    _technicianSignature = json['technician_signature'];
    _createdAt = json['created_at'];
  }
  String? _id;
  String? _jobId;
  String? _startDate;
  String? _endDate;
  String? _remark;
  dynamic _endJobRemark;
  String? _customerSignature;
  String? _technicianSignature;
  String? _createdAt;
JobRequests copyWith({  String? id,
  String? jobId,
  String? startDate,
  String? endDate,
  String? remark,
  dynamic endJobRemark,
  String? customerSignature,
  String? technicianSignature,
  String? createdAt,
}) => JobRequests(  id: id ?? _id,
  jobId: jobId ?? _jobId,
  startDate: startDate ?? _startDate,
  endDate: endDate ?? _endDate,
  remark: remark ?? _remark,
  endJobRemark: endJobRemark ?? _endJobRemark,
  customerSignature: customerSignature ?? _customerSignature,
  technicianSignature: technicianSignature ?? _technicianSignature,
  createdAt: createdAt ?? _createdAt,
);
  String? get id => _id;
  String? get jobId => _jobId;
  String? get startDate => _startDate;
  String? get endDate => _endDate;
  String? get remark => _remark;
  dynamic get endJobRemark => _endJobRemark;
  String? get customerSignature => _customerSignature;
  String? get technicianSignature => _technicianSignature;
  String? get createdAt => _createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['job_id'] = _jobId;
    map['start_date'] = _startDate;
    map['end_date'] = _endDate;
    map['remark'] = _remark;
    map['end_job_remark'] = _endJobRemark;
    map['customer_signature'] = _customerSignature;
    map['technician_signature'] = _technicianSignature;
    map['created_at'] = _createdAt;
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

/// tech_id : "2"
/// name : "Vasant"
/// company_name : "Cool Services"
/// contact_number : "7802943991"
/// email : "vasant@coronation.in"
/// area : "Chandkheda"
/// city : "Ahmedabad"
/// state : "Gujarat"
/// pincode : "382424"
/// service : "Test Service"
/// experience : "3"
/// is_active : "1"
/// profile_picture : null
/// created_at : "1768904248"
/// updated_at : null
/// deleted_at : null

TechnicianDetails technicianDetailsFromJson(String str) => TechnicianDetails.fromJson(json.decode(str));
String technicianDetailsToJson(TechnicianDetails data) => json.encode(data.toJson());
class TechnicianDetails {
  TechnicianDetails({
      String? techId, 
      String? name, 
      String? companyName, 
      String? contactNumber, 
      String? email, 
      String? area, 
      String? city, 
      String? state, 
      String? pincode, 
      String? service, 
      String? experience, 
      String? isActive, 
      dynamic profilePicture, 
      String? createdAt, 
      dynamic updatedAt, 
      dynamic deletedAt,}){
    _techId = techId;
    _name = name;
    _companyName = companyName;
    _contactNumber = contactNumber;
    _email = email;
    _area = area;
    _city = city;
    _state = state;
    _pincode = pincode;
    _service = service;
    _experience = experience;
    _isActive = isActive;
    _profilePicture = profilePicture;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deletedAt = deletedAt;
}

  TechnicianDetails.fromJson(dynamic json) {
    _techId = json['user_id'];
    _name = json['name'];
    _companyName = json['company_name'];
    _contactNumber = json['contact_no'];
    _email = json['email'];
    _area = json['area'];
    _city = json['city'];
    _state = json['state'];
    _pincode = json['pincode'];
    _service = json['service'];
    _experience = json['experience'];
    _isActive = json['is_active'];
    _profilePicture = json['profile_picture'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _deletedAt = json['deleted_at'];
  }
  String? _techId;
  String? _name;
  String? _companyName;
  String? _contactNumber;
  String? _email;
  String? _area;
  String? _city;
  String? _state;
  String? _pincode;
  String? _service;
  String? _experience;
  String? _isActive;
  dynamic _profilePicture;
  String? _createdAt;
  dynamic _updatedAt;
  dynamic _deletedAt;
TechnicianDetails copyWith({  String? techId,
  String? name,
  String? companyName,
  String? contactNumber,
  String? email,
  String? area,
  String? city,
  String? state,
  String? pincode,
  String? service,
  String? experience,
  String? isActive,
  dynamic profilePicture,
  String? createdAt,
  dynamic updatedAt,
  dynamic deletedAt,
}) => TechnicianDetails(  techId: techId ?? _techId,
  name: name ?? _name,
  companyName: companyName ?? _companyName,
  contactNumber: contactNumber ?? _contactNumber,
  email: email ?? _email,
  area: area ?? _area,
  city: city ?? _city,
  state: state ?? _state,
  pincode: pincode ?? _pincode,
  service: service ?? _service,
  experience: experience ?? _experience,
  isActive: isActive ?? _isActive,
  profilePicture: profilePicture ?? _profilePicture,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deletedAt: deletedAt ?? _deletedAt,
);
  String? get techId => _techId;
  String? get name => _name;
  String? get companyName => _companyName;
  String? get contactNumber => _contactNumber;
  String? get email => _email;
  String? get area => _area;
  String? get city => _city;
  String? get state => _state;
  String? get pincode => _pincode;
  String? get service => _service;
  String? get experience => _experience;
  String? get isActive => _isActive;
  dynamic get profilePicture => _profilePicture;
  String? get createdAt => _createdAt;
  dynamic get updatedAt => _updatedAt;
  dynamic get deletedAt => _deletedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['user_id'] = _techId;
    map['name'] = _name;
    map['company_name'] = _companyName;
    map['contact_no'] = _contactNumber;
    map['email'] = _email;
    map['area'] = _area;
    map['city'] = _city;
    map['state'] = _state;
    map['pincode'] = _pincode;
    map['service'] = _service;
    map['experience'] = _experience;
    map['is_active'] = _isActive;
    map['profile_picture'] = _profilePicture;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['deleted_at'] = _deletedAt;
    return map;
  }

}