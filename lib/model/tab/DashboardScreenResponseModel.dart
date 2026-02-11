import 'dart:convert';
/// success : 1
/// message : "Dashboard data found"
/// dashboardData : {"total_jobs":5,"pending_jobs":1,"in_progress_jobs":4,"completed_jobs":0,"jobs_by_date":[{"date":"12-01-2026","job_count":1},{"date":"20-01-2026","job_count":1},{"date":"22-01-2026","job_count":1},{"date":"23-01-2026","job_count":1},{"date":"26-01-2026","job_count":1}],"monthly_collection":18499,"total_job_amount":252648,"total_pending":234149}

DashboardScreenResponseModel dashboardScreenResponseModelFromJson(String str) => DashboardScreenResponseModel.fromJson(json.decode(str));
String dashboardScreenResponseModelToJson(DashboardScreenResponseModel data) => json.encode(data.toJson());
class DashboardScreenResponseModel {
  DashboardScreenResponseModel({
      num? success, 
      String? message, 
      DashboardData? dashboardData,}){
    _success = success;
    _message = message;
    _dashboardData = dashboardData;
}

  DashboardScreenResponseModel.fromJson(dynamic json) {
    _success = json['success'];
    _message = json['message'];
    _dashboardData = json['data'] != null ? DashboardData.fromJson(json['data']) : null;
  }
  num? _success;
  String? _message;
  DashboardData? _dashboardData;
DashboardScreenResponseModel copyWith({  num? success,
  String? message,
  DashboardData? dashboardData,
}) => DashboardScreenResponseModel(  success: success ?? _success,
  message: message ?? _message,
  dashboardData: dashboardData ?? _dashboardData,
);
  num? get success => _success;
  String? get message => _message;
  DashboardData? get dashboardData => _dashboardData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    map['message'] = _message;
    if (_dashboardData != null) {
      map['data'] = _dashboardData?.toJson();
    }
    return map;
  }

}

/// total_jobs : 5
/// pending_jobs : 1
/// in_progress_jobs : 4
/// completed_jobs : 0
/// jobs_by_date : [{"date":"12-01-2026","job_count":1},{"date":"20-01-2026","job_count":1},{"date":"22-01-2026","job_count":1},{"date":"23-01-2026","job_count":1},{"date":"26-01-2026","job_count":1}]
/// monthly_collection : 18499
/// total_job_amount : 252648
/// total_pending : 234149

DashboardData dashboardDataFromJson(String str) => DashboardData.fromJson(json.decode(str));
String dashboardDataToJson(DashboardData data) => json.encode(data.toJson());
class DashboardData {
  DashboardData({
      num? totalJobs, 
      num? pendingJobs, 
      num? inProgressJobs, 
      num? completedJobs, 
      List<JobsByDate>? jobsByDate, 
      num? monthlyCollection, 
      num? totalJobAmount, 
      num? totalPending,}){
    _totalJobs = totalJobs;
    _pendingJobs = pendingJobs;
    _inProgressJobs = inProgressJobs;
    _completedJobs = completedJobs;
    _jobsByDate = jobsByDate;
    _monthlyCollection = monthlyCollection;
    _totalJobAmount = totalJobAmount;
    _totalPending = totalPending;
}

  DashboardData.fromJson(dynamic json) {
    _totalJobs = json['total_jobs'];
    _pendingJobs = json['pending_jobs'];
    _inProgressJobs = json['in_progress_jobs'];
    _completedJobs = json['completed_jobs'];
    if (json['jobs_by_date'] != null) {
      _jobsByDate = [];
      json['jobs_by_date'].forEach((v) {
        _jobsByDate?.add(JobsByDate.fromJson(v));
      });
    }
    _monthlyCollection = json['monthly_collection'];
    _totalJobAmount = json['total_job_amount'];
    _totalPending = json['total_pending'];
  }
  num? _totalJobs;
  num? _pendingJobs;
  num? _inProgressJobs;
  num? _completedJobs;
  List<JobsByDate>? _jobsByDate;
  num? _monthlyCollection;
  num? _totalJobAmount;
  num? _totalPending;
DashboardData copyWith({  num? totalJobs,
  num? pendingJobs,
  num? inProgressJobs,
  num? completedJobs,
  List<JobsByDate>? jobsByDate,
  num? monthlyCollection,
  num? totalJobAmount,
  num? totalPending,
}) => DashboardData(  totalJobs: totalJobs ?? _totalJobs,
  pendingJobs: pendingJobs ?? _pendingJobs,
  inProgressJobs: inProgressJobs ?? _inProgressJobs,
  completedJobs: completedJobs ?? _completedJobs,
  jobsByDate: jobsByDate ?? _jobsByDate,
  monthlyCollection: monthlyCollection ?? _monthlyCollection,
  totalJobAmount: totalJobAmount ?? _totalJobAmount,
  totalPending: totalPending ?? _totalPending,
);
  num? get totalJobs => _totalJobs;
  num? get pendingJobs => _pendingJobs;
  num? get inProgressJobs => _inProgressJobs;
  num? get completedJobs => _completedJobs;
  List<JobsByDate>? get jobsByDate => _jobsByDate;
  num? get monthlyCollection => _monthlyCollection;
  num? get totalJobAmount => _totalJobAmount;
  num? get totalPending => _totalPending;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_jobs'] = _totalJobs;
    map['pending_jobs'] = _pendingJobs;
    map['in_progress_jobs'] = _inProgressJobs;
    map['completed_jobs'] = _completedJobs;
    if (_jobsByDate != null) {
      map['jobs_by_date'] = _jobsByDate?.map((v) => v.toJson()).toList();
    }
    map['monthly_collection'] = _monthlyCollection;
    map['total_job_amount'] = _totalJobAmount;
    map['total_pending'] = _totalPending;
    return map;
  }

}

/// date : "12-01-2026"
/// job_count : 1

JobsByDate jobsByDateFromJson(String str) => JobsByDate.fromJson(json.decode(str));
String jobsByDateToJson(JobsByDate data) => json.encode(data.toJson());
class JobsByDate {
  JobsByDate({
      String? date, 
      num? jobCount,}){
    _date = date;
    _jobCount = jobCount;
}

  JobsByDate.fromJson(dynamic json) {
    _date = json['date'];
    _jobCount = json['job_count'];
  }
  String? _date;
  num? _jobCount;
JobsByDate copyWith({  String? date,
  num? jobCount,
}) => JobsByDate(  date: date ?? _date,
  jobCount: jobCount ?? _jobCount,
);
  String? get date => _date;
  num? get jobCount => _jobCount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = _date;
    map['job_count'] = _jobCount;
    return map;
  }

}