import 'dart:convert';

import 'package:ac_service/model/lead/LeadDetailResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/lead/add_follow_up_screen.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:ac_service/widgets/loading.dart';
import 'package:ac_service/widgets/no_data.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonModel.dart';
import '../../model/CommonResponseModel.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/no_internet.dart';

class LeadDetailScreen extends StatefulWidget {
  final String leadId;
  const LeadDetailScreen(this.leadId, {super.key});

  @override
  BaseState<LeadDetailScreen> createState() => _LeadDetailScreenState();
}

class _LeadDetailScreenState extends BaseState<LeadDetailScreen> {

  bool isLoading =  false;
  bool isSuccessBack =  false;

  String leadId = "";

  LeadDetailData leadDetailData = LeadDetailData();
  List<CommonValueModel> listLeadPriority = [];
  List<StatusHistory> listStatusHistory = [];

  @override
  void initState() {
    leadId = (widget as LeadDetailScreen).leadId;
    setData();
    fetchLeadDetail();
    super.initState();
  }

  setData(){
    listLeadPriority = [
      CommonValueModel(displayValue: "Hot", passValue: "Hot", dayId: ""),
      CommonValueModel(displayValue: "Cold", passValue: "Cold", dayId: ""),
      CommonValueModel(displayValue: "Warm", passValue: "Warm", dayId: ""),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if(!didPop)
        {
          if(isSuccessBack)
          {
            Navigator.pop(context, "success");
          }
          else
          {
            Navigator.pop(context);
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if(isSuccessBack)
              {
                Navigator.pop(context, "success");
              }
              else
              {
                Navigator.pop(context);
              }
            },
            child: getBackArrow(),
          ),
          titleSpacing: 0,
          backgroundColor: white,
          elevation: 0,
          centerTitle: false,
          title: getTitle(""),
        ),
        body:!isOnline ? MyNoInternetWidget(() {}) : SafeArea(
          child: RefreshIndicator(
            onRefresh: _refresh,
            color: brandColor,
            child: isLoading ?
            Center(
              child: LoadingWidget(),
            ) :
            (leadDetailData.id?.isEmpty ?? true) ?
            Center(
              child: NoDataWidget(message: "Lead Detail Not Found", image: "assets/images/ic_leads_in_active.png"),
            ) :
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(kButtonCornerRadius),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withValues(alpha: 0.1),
                                  spreadRadius: 5, //spread radius
                                  blurRadius: 9, // blur radius
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        toDisplayCase(leadDetailData.name ?? ""),
                                        style: getBoldTextStyle(fontSize: 16, color: black),
                                      ),
                                    ),
                                    const Gap(10),
                                    GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () {
                                        openChangeStatusDialog(leadDetailData);
                                      },
                                      child: Container(
                                          decoration: BoxDecoration(
                                            color: getPriorityColor(leadDetailData.priority ?? "").withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          padding: const EdgeInsets.only(left: 12, right: 12, top: 4, bottom: 4),
                                          margin: const EdgeInsets.only(right: 4),
                                          child: Row(
                                            children: [
                                              Text(
                                                "${leadDetailData.priority}",
                                                style: getMediumTextStyle(fontSize: 12, color: getPriorityColor(leadDetailData.priority ?? "")),
                                              ),
                                              const Gap(10),
                                              Image.asset("assets/images/ic_down.png", height: 16, width: 16, color: getPriorityColor(leadDetailData.priority ?? ""),)
                                            ],
                                          )
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/ic_stage.png",
                                      height: 18,
                                      width: 18,
                                      color: black,
                                    ),
                                    const Gap(10),
                                    Expanded(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            getStatusName("${leadDetailData.status}"),
                                            style: getMediumTextStyle(fontSize: 12, color: getStatusColor("${leadDetailData.status}")),
                                          ),
                                          Expanded(
                                            child: Text(
                                              " - Lead (${timestampToDate(int.tryParse("${leadDetailData.createdAt}") ?? 0)})",
                                              style: getMediumTextStyle(fontSize: 12, color: blackLight),
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                const Gap(10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/ic_email.png",
                                      height: 18,
                                      width: 18,
                                      color: black,
                                    ),
                                    const Gap(10),
                                    Expanded(
                                      child: Text(
                                        leadDetailData.email ?? "",
                                        style: getMediumTextStyle(fontSize: 12, color: blackLight),
                                      ),
                                    )
                                  ],
                                ),
                                const Gap(10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/ic_call.png",
                                      height: 18,
                                      width: 18,
                                      color: black,
                                    ),
                                    const Gap(10),
                                    Expanded(
                                      child: Text(
                                        leadDetailData.contactNo ?? "",
                                        style: getMediumTextStyle(fontSize: 12, color: blackLight),
                                      ),
                                    )
                                  ],
                                ),
                                const Gap(10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Image.asset(
                                      "assets/images/ic_location.png",
                                      height: 18,
                                      width: 18,
                                      color: black,
                                    ),
                                    const Gap(10),
                                    Expanded(
                                      child: Text(
                                        "${leadDetailData.address ?? ""}, ${leadDetailData.city}, ${leadDetailData.state} - ${leadDetailData.zipcode}",
                                        style: getMediumTextStyle(fontSize: 12, color: blackLight),
                                      ),
                                    )
                                  ],
                                ),
                                const Gap(10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/ic_service.png",
                                      height: 18,
                                      width: 18,
                                      color: black,
                                    ),
                                    const Gap(10),
                                    Expanded(
                                      child: Text(
                                        "Type : ${leadDetailData.type ?? ""}",
                                        style: getMediumTextStyle(fontSize: 12, color: blackLight),
                                      ),
                                    )
                                  ],
                                ),
                                const Gap(10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/ic_remarks.png",
                                      height: 18,
                                      width: 18,
                                      color: black,
                                    ),
                                    const Gap(10),
                                    Expanded(
                                      child: Text(
                                        leadDetailData.remarks ?? "",
                                        style: getMediumTextStyle(fontSize: 12, color: blackLight),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: listStatusHistory.isNotEmpty,
                            child: Container(
                              margin: const EdgeInsets.only(top: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Followup History",
                                    style: getMediumTextStyle(fontSize: 16),
                                  ),
                                  const Gap(22),
                                  ListView.builder(
                                    itemCount: listStatusHistory.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
          
                                      var data = listStatusHistory[index];
          
                                      return Container(
                                        margin: const EdgeInsets.only(left: 10, right: 10, bottom: 0),
                                        child: IntrinsicHeight(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset('assets/images/ic_chat_lead.png',width: 32,height: 32,),
                                                  Expanded(
                                                    child: Visibility(
                                                      visible: index != listStatusHistory.length - 1,
                                                      child: Container(
                                                        width: 0.7,
                                                        color: black,
                                                        height: 50,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Expanded(
                                                child: Container(
                                                  margin: const EdgeInsets.only(left: 10, right: 10),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        data.leadStage ?? "",
                                                        style: getSemiBoldTextStyle(fontSize: 14, color: black),
                                                      ),
                                                      Visibility(
                                                        visible: data.followupComments?.isNotEmpty ?? false,
                                                        child: Container(
                                                          margin: const EdgeInsets.only(top: 4),
                                                          child: Text(
                                                            data.followupComments ?? "",
                                                            style: getMediumTextStyle(fontSize: 12, color: blackLight),
                                                          ),
                                                        )
                                                      ),
                                                      Visibility(
                                                        visible: data.nextFollowupDate?.isNotEmpty ?? false,
                                                        child: Text(
                                                          timestampToDate(int.tryParse(data.nextFollowupDate ?? "") ?? 0),
                                                          style: getMediumTextStyle(fontSize: 10, color: gray),
                                                        ),
                                                      ),
                                                      const Gap(8),
                                                    ],
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 4),
                  width: MediaQuery.of(context).size.width,
                  child: getCommonButton(
                      "Add Followup",
                      false,
                      () async{
                        var value = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddFollowUpScreen(leadDetailData),));
                        if (value == "success")
                        {
                          fetchLeadDetail();
                        }
                      },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _refresh() async{
    await fetchLeadDetail();
  }

  Color getPriorityColor(String priority) {
    Color priorityColor = black;
    if(priority == "Hot")
    {
      priorityColor = hotPriority;
    }
    else if(priority == "Cold")
    {
      priorityColor = coldPriority;
    }
    else if(priority == "Warm")
    {
      priorityColor = warmPriority;
    }
    return priorityColor;
  }

  Color getStatusColor(String status) {
    Color statusColor = black;
    if(status == "1")
    {
      statusColor = newStatus;
    }
    else if(status == "2")
    {
      statusColor = calledStatus;
    }
    else if(status == "3")
    {
      statusColor = convertedStatus;
    }
    else if(status == "4")
    {
      statusColor = lostStatus;
    }
    else
    {
      statusColor = brandColor;
    }
    return statusColor;
  }

  String getStatusName(String status) {
    String statusName = "";
    if(status == "1")
    {
      statusName = "New";
    }
    else if(status == "2")
    {
      statusName = "Called";
    }
    else if(status == "3")
    {
      statusName = "Converted";
    }
    else if(status == "4")
    {
      statusName = "Lost";
    }
    return statusName;
  }

  openChangeStatusDialog(LeadDetailData getSet){
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.85,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  getBottomSheetHeaderWithoutButton(context, "Select Priority"),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: listLeadPriority.length,
                      physics: BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(0),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            changeStatus(getSet, listLeadPriority[index].passValue);
                            Navigator.pop(context);
                          },
                          child: getBottomSheetItemWithoutSelection(listLeadPriority[index].displayValue, getSet.priority == listLeadPriority[index].passValue, false),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  changeStatus(LeadDetailData getSet, String status) async{
    if(isOnline)
    {
      HttpWithMiddleware http = logger();
      final url = Uri.parse(apiAddLead);

      Map<String, String> jsonBody = {
        "id": getSet.id ?? "",
        "name": getSet.name ?? "",
        "contact_no": getSet.contactNo ?? "",
        "email": getSet.email ?? "",
        "address": getSet.address ?? "",
        "city": getSet.city ?? "",
        "state": getSet.state ?? "",
        "zipcode": getSet.zipcode ?? "",
        "type": getSet.type ?? "",
        "priority": status,
        "status": getSet.status ?? "",
        "remarks": getSet.remarks ?? "",
        "assigned_to": getSet.assignedTo ?? "",
      };

      final response = await http.post(url, body: jsonBody, headers: {"Authorization": getToken()});
      final statusCode = response.statusCode;
      final body = response.body;
      Map<String, dynamic> user = jsonDecode(body);
      var dataResponse = CommonResponseModel.fromJson(user);

      if(statusCode == 200 && dataResponse.success == 1)
      {
        // showToast(dataResponse.message, context);
        showToast("Priority updated successfully", context);
        isSuccessBack = true;
        getSet.priority = status;
        setState(() {});
      }
      else
      {
        isSuccessBack = false;
        showToast(dataResponse.message, context);
        print("success code is 0");
      }

    }
    else
    {
      noInterNet(context);
    }
  }

  // changeStatus(LeadDetailData getSet, String status) async{
  //   if(isOnline)
  //   {
  //     HttpWithMiddleware http = logger();
  //     final url = Uri.parse(apiLeadChangeStatus);
  //
  //     Map<String, String> jsonBody = {
  //       "id": getSet.id ?? "",
  //       "status": status
  //     };
  //
  //     final response = await http.post(url, body: jsonBody, headers: {"Authorization": getToken()});
  //     final statusCode = response.statusCode;
  //     final body = response.body;
  //     Map<String, dynamic> user = jsonDecode(body);
  //     var dataResponse = CommonResponseModel.fromJson(user);
  //
  //     if(statusCode == 200 && dataResponse.success == 1)
  //     {
  //       showToast(dataResponse.message, context);
  //       getSet.status = status;
  //       setState(() {});
  //     }
  //     else
  //     {
  //       showToast(dataResponse.message, context);
  //       print("success code is 0");
  //     }
  //   }
  //   else
  //   {
  //     noInterNet(context);
  //   }
  // }

  fetchLeadDetail() async{
    if(isOnline)
    {
      try
      {
        setState(() {
          isLoading = true;
        });

        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiLeadDetail);

        Map<String, String> jsonBody = {
          "id": leadId,
        };

        final response = await http.post(url, body: jsonBody, headers: {"Authorization": getToken()});
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = LeadDetailResponseModel.fromJson(user);

        if(statusCode == 200 && dataResponse.success == 1)
        {
          leadDetailData = dataResponse.leadDetailData ?? LeadDetailData();
          listStatusHistory = leadDetailData.statusHistory ?? [];

          setState(() {});
        }
        else
        {
          showToast(dataResponse.message, context);
          print("success code is 0");
        }

        setState(() {
          isLoading = false;
        });
      }
      catch(e)
      {
        print("Failed fetch lead detail : $e");
        if(mounted)
        {
          setState(() {
            isLoading = false;
            leadDetailData = LeadDetailData();
          });
        }
      }

    }
    else
    {
      noInterNet(context);
    }
  }

  @override
  void castStatefulWidget() {
    widget as LeadDetailScreen;
  }
}
