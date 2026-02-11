import 'package:pretty_http_logger/pretty_http_logger.dart';

///live base url
const String apiUrl = "https://coolservice.saltpixels.in/ac_portal/api/Services/";

///Local base url
// const String apiUrl = "http://192.168.29.97/ac_portal/api/services/";

// LogLevel.BODY to set none when upload in play store
logger() => HttpWithMiddleware.build(middlewares: [
  HttpLogger(logLevel: LogLevel.BODY)
]);

//auth
String apiSendOtp = "login";
String apiVerifyOtp = "verifyOtp";

//jobs
String apiJobList = "manage_jobs/list";
String apiJobDetails = "manage_jobs/details";
String apiSaveJob = "manage_jobs/save";
String apiDeleteJob = "manage_jobs/delete";
String apiStartJob = "manage_jobs/start_job";
String apiEndJob = "manage_jobs/end_job";
String apiAddPayment = "manage_jobs/add_payment";
String apiTransferJob = "manage_jobs/transfer_job";

//services
String apiServiceList = "manage_services/list";
String apiSaveService = "manage_services/save";
String apiDeleteService = "manage_services/delete";

//dashboard
String apiDashboard = "dashboard";

// technician
String apiTechnicianList = "manage_technician/list";
String apiJobHistoryList = "manage_technician/job_history";

//lead
String apiLeadList = "${apiUrl}manage_leads/list";
String apiLeadDelete = "${apiUrl}manage_leads/delete";
String apiAddLead = "${apiUrl}manage_leads/save";
String apiLeadChangeStatus = "${apiUrl}manage_leads/change_status";
String apiLeadDetail = "${apiUrl}manage_leads/details";
String apiAddFollowUp = "${apiUrl}manage_leads/add_followup";

//user
String apiUserDetails = "manageUsers/details";
String apiUserList = "manageUsers/list";
String apiUpdateUser = "manageUsers/save";
String apiDeleteUser = "manageUsers/delete";


