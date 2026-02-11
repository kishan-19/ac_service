import 'dart:convert';

import '../model/auth/OtpVerificationResponseModel.dart';
import 'session_manager_methods.dart';

class SessionManager {
  final String isLoggedIn = "isLoggedIn";
  final String token = "Token";
  final String name = "name";
  final String userID = "UserId";
  final String userType = "userType";
  final String userRoleId = "userRoleId";
  final String email = "email";
  final String contactNo = "contact_no";

  final String isAdmin = "isAdmin";


  final String permissionList = "PERMISSION_LIST";

  Future createLoginSession(String authToken, String id,String userName,String userEmail,String userConNumber,String loginUserType,String userRole) async
  {
    await SessionManagerMethods.setBool(isLoggedIn, true);
    await SessionManagerMethods.setString(token, authToken);
    await SessionManagerMethods.setString(userID, id);
    await SessionManagerMethods.setString(name, userName);
    await SessionManagerMethods.setString(email, userEmail);
    await SessionManagerMethods.setString(contactNo, userConNumber);
    await SessionManagerMethods.setString(userType, loginUserType);
    await SessionManagerMethods.setString(userRoleId, userRole);
  }

  String getAuthToken(){
    return SessionManagerMethods.getString(token) ?? "";
  }

  String getUserId(){
    return SessionManagerMethods.getString(userID) ?? "";
  }
  String getUserRoleId(){
    return SessionManagerMethods.getString(userRoleId) ?? "";
  }

  bool? checkIsLoggedIn() {
    return SessionManagerMethods.getBool(isLoggedIn);
  }

  Future<void> setIsLoggedIn(bool isLogin)async {
    await SessionManagerMethods.setBool(isLoggedIn, isLogin);
  }

  String getUserType(){
    return SessionManagerMethods.getString(userType) ?? "";
  }


  Future<void> setPermissionsList(List<Permissions> list) async {
    final jsonList = list.map((perm) => perm.toJson()).toList();
    await SessionManagerMethods.setString(permissionList, jsonEncode(jsonList));
  }

  List<Permissions> getPermissionsList() {
    final jsonString = SessionManagerMethods.getString(permissionList);
    if (jsonString != null)
    {
      try
      {
        List<dynamic> jsonList = jsonDecode(jsonString);
        return jsonList.map((item) => Permissions.fromJson(item)).toList();
      }
      catch (e)
      {
        print("Error decoding permissions list: $e");
        return [];
      }
    }
    return [];
  }
}