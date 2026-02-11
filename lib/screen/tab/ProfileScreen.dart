import 'dart:async';
import 'dart:convert';

import 'package:ac_service/constant/colors.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/edit_profile/EditProfileScreen.dart';
import 'package:ac_service/screen/history/JobListHistoryScreen.dart';
import 'package:ac_service/screen/auth/LoginScreen.dart';
import 'package:ac_service/screen/services/ServicesListScreen.dart';
import 'package:ac_service/screen/termsAndCondition/TermsAndConditionsScreen.dart';
import 'package:ac_service/screen/users/AllUserListScreen.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:ac_service/utils/session_manager_methods.dart';
import 'package:ac_service/widgets/no_internet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../model/tab/ProfileScreenResponseModel.dart';
import '../../utils/MessageHandler.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/placeholder_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  BaseState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends BaseState<ProfileScreen> {
  bool _isLoading = false;
  UserData userData = UserData();

  final Handler _handler = Handler();
  StreamSubscription<MessageFromHandler>? _subscription;

  @override
  void initState() {
    _fetchUserDetailsList();
    _subscription = _handler.stream.listen((message) {
      if(message.what == 700) {
        _fetchUserDetailsList();
      }
    },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: getTitle("PROFILE"),
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 16,
        actionsPadding: EdgeInsets.only(right: 8),
        actions: [
          Visibility(
            visible: !_isLoading,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () async {
                openLogoutDialog();
              },
              child: Image.asset(
                "assets/images/ic_logout.png",
                height: 26,
                width: 26,
              ),
            ),
          ),
        ],
      ),

      body: isOnline
          ? SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: _isLoading ? profileScreenLoadingPlaceholder() : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: getCommonCard(border: Border(bottom: BorderSide(color: brandColor,width: 5))),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                              border: Border.all(
                                color: textFieldBorder,
                              ),
                              shape: BoxShape.circle
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child:(userData.profilePicture == null || userData.profilePicture == "")
                                ? Image.asset(
                              "assets/images/ic_placeholder_image.png",
                                 fit: BoxFit.cover,
                                )
                                : CachedNetworkImage(
                              imageUrl: userData.profilePicture ?? "",
                              fit: BoxFit.cover,
                              placeholder: (context, url) =>
                                  Image.asset("assets/images/ic_placeholder_image.png",fit: BoxFit.cover,),
                              errorWidget: (context, url, error) {
                                return Image.asset(
                                  "assets/images/ic_placeholder_image.png",
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                        ),
                        const Gap(14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                userData.name == "" ? "-" : userData.name ?? "-",
                                style: getSemiBoldTextStyle(fontSize: 14),
                              ),
                              Container(
                                padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
                                decoration: BoxDecoration(
                                  color: brandColor.withValues(alpha: 0.1),
                                  borderRadius: BorderRadiusGeometry.circular(20)
                                ),
                                child: Text(
                                  userData.roleName == "" ? "-" : userData.roleName ?? "-",
                                  style: getSemiBoldTextStyle(fontSize: 12, color: brandColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () async {
                            final value = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => EditProfileScreen(getSet: userData,)
                              ),
                            );
                            if (value == "success") {
                              _fetchUserDetailsList();
                            }
                          },
                          child: Image.asset(
                            "assets/images/ic_editProfile.png",
                            height: 26,
                            width: 26,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(12),
                  Visibility(
                    visible: getIsAdmin() == true || getIsMasterAdmin(),
                    child: Container(
                      margin: EdgeInsets.only(bottom: 12),
                      child: _getCommonCard(
                        "Services",
                        () {
                          startActivity(context, ServicesListScreen());
                        },
                        "ic_service"
                      ),
                    ),
                  ),
                  _getCommonCard(
                    "History",
                    () {
                      startActivity(context, CompletedJobListScreen());
                    },
                    "ic_history"
                  ),
                  const Gap(12),
                  Visibility(
                    visible: getIsMasterAdmin() == true,
                    child: Container(
                      margin: EdgeInsets.only(bottom: 12),
                      child: _getCommonCard(
                          "Users",
                              () {
                            startActivity(context, AllUserListScreen());
                          },
                          "ic_user_icon"
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(14),
                    width: double.infinity,
                    decoration: getCommonCard(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Total Earning"),
                        Text("${userData.totalEarning ?? 0}₹", style: getSemiBoldTextStyle(color: brandColor)),
                      ],
                    ),
                  ),
                  const Gap(12),
                  _getCommonCard(
                    "Terms & Conditions",
                    ()=>startActivity(context, TermsAndConditionsScreen()),
                    "ic_file"
                    ),
                  const Gap(100)
                  ],
                ),
            ),
          )
          : MyNoInternetWidget(() {}),
    );
  }

  Widget _getCommonCard(
    String title,
    VoidCallback onTab,
    String priFixIconName,
  ) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTab,
      child: Container(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 18, bottom: 18),
        decoration: getCommonCard(),
        child: Row(
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 8,
                children: [
                  Image.asset(
                    "assets/images/$priFixIconName.png",
                    height: 18,
                    width: 18,
                  ),
                  Text(title, style: getMediumTextStyle(fontSize: 14)),
                ],
              ),
            ),
            Image.asset(
              "assets/images/ic_forward_arrow.png",
              height: 18,
              width: 18,
            ),
          ],
        ),
      ),
    );
  }

  openLogoutDialog(){
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12))),
      builder: (BuildContext context) {
        return Wrap(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)), color: white),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  getBottomSheetHeaderWithoutButton(context, "Logout"),
                  Text(
                    "Are you sure you want to logout?",
                    style: getMediumTextStyle(fontSize: 16),
                  ),
                  const Gap(20),
                  Row(
                    children: [
                      Expanded(
                        child: getCommonButtonWithBorder(
                         "No",
                         false,
                             () {
                           Navigator.pop(context);
                         }
                        ),
                      ),
                      const Gap(20),
                      Expanded(
                        child: getCommonButton(
                          "Yes",
                          false,
                              () async {
                            await SessionManagerMethods.clear();
                            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()), (Route<dynamic> route) => false);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  _fetchUserDetailsList() async {
    if (isOnline) {
      try {
        setState(() {
          _isLoading = true;
        });

        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiUrl + apiUserDetails,);

        final  Map<String, String> jsonBody = {
          "user_id": sessionManager.getUserId(),
        };


        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = ProfileScreenResponseModel.fromJson(user);

        print("Display status code : $statusCode");

        if (statusCode == 200 && dataResponse.success == 1) {
          userData = dataResponse.userData ?? UserData();
          setState(() {
            _isLoading = false;
          });
        } else {
          showToast(dataResponse.message, context);
          setState(() {
            _isLoading = false;
          });
        }
      } catch (error) {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
        print("Failed to fetch  user details : $error");
      }
    } else {
      noInterNet(context);
    }
  }

  @override
  void castStatefulWidget() {
    widget is ProfileScreen;
  }
}
