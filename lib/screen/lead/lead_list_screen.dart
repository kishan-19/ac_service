import 'dart:convert';

import 'package:ac_service/model/CommonResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/lead/lead_detail_screen.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:ac_service/widgets/no_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonModel.dart';
import '../../model/lead/LeadListResponseModel.dart';
import '../../model/services/serviceScreenResponseModel.dart';
import '../../widgets/common_popup_menu.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/loading_more.dart';
import '../../widgets/no_internet.dart';
import '../../widgets/placeholder_tile.dart';
import 'add_lead_screen.dart';

class LeadListScreen extends StatefulWidget {
  const LeadListScreen({super.key});

  @override
  BaseState<LeadListScreen> createState() => _LeadListScreenState();
}

class _LeadListScreenState extends BaseState<LeadListScreen> {

  bool isLoading = false;
  bool isSearchOpen = false;
  bool isLoadingMore = false;
  bool isLastPage = false;
  bool isScrollingDown = false;
  bool isServiceDataLoading = false;

  int pageIndex = 0;
  final int pageResult = 20;

  String searchValue = "";
  String selectedStatus = "Select Status";
  String selectedPriority = "Select Priority";
  String selectedType = "Select Type";
  String selectedStatusId = "";
  String selectedPriorityId = "";
  String selectedTypeId = "";
  String totalRecord = "0";

  TextEditingController searchController = TextEditingController();
  ScrollController _scrollViewController = ScrollController();

  List<LeadListData> listLeadData = [];
  // List<CommonValueModel> listLeadType = [];
  List<CommonValueModel> listLeadPriority = [];
  List<CommonValueModel> listLeadStatus = [];
  List<ServiceData> listServiceData = [];

  @override
  void initState() {
    setData();
    fetchServiceList();
    fetchLeadList(true);
    _scrollViewController = ScrollController();
    _scrollViewController.addListener(() {
      if (_scrollViewController.position.userScrollDirection == ScrollDirection.reverse) {
        if (!isScrollingDown)
        {
          isScrollingDown = true;
          setState(() {});
        }
      }

      if (_scrollViewController.position.userScrollDirection == ScrollDirection.forward) {
        if (isScrollingDown)
        {
          isScrollingDown = false;
          setState(() {});
        }
      }
      pagination();
    });
    super.initState();
  }

  setData(){
    // listLeadType = [
    //   CommonValueModel(displayValue: "New Install", passValue: "new_install", dayId: ""),
    //   CommonValueModel(displayValue: "AC Service", passValue: "ac_service", dayId: ""),
    //   CommonValueModel(displayValue: "Ac Jet Service", passValue: "ac_jet_service", dayId: ""),
    //   CommonValueModel(displayValue: "Maintenance", passValue: "maintenance", dayId: ""),
    //   CommonValueModel(displayValue: "Repair", passValue: "repair", dayId: ""),
    // ];

    listLeadPriority = [
      CommonValueModel(displayValue: "Hot", passValue: "Hot", dayId: ""),
      CommonValueModel(displayValue: "Cold", passValue: "Cold", dayId: ""),
      CommonValueModel(displayValue: "Warm", passValue: "Warm", dayId: ""),
    ];

    listLeadStatus = [
      CommonValueModel(displayValue: "New", passValue: "1", dayId: ""),
      CommonValueModel(displayValue: "Called", passValue: "2", dayId: ""),
      CommonValueModel(displayValue: "Converted", passValue: "3", dayId: ""),
      CommonValueModel(displayValue: "Lost", passValue: "4", dayId: ""),
    ];
  }

  void pagination() {
    if (!isLastPage && !isLoadingMore && listLeadData.isNotEmpty) {
      if (_scrollViewController.position.pixels ==
          _scrollViewController.position.maxScrollExtent) {
        setState(() {
          isLoadingMore = true;
          fetchLeadList(false);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: getTitle("LEAD ($totalRecord)"),
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 16,
        actionsPadding: EdgeInsets.only(right: 8),
        actions: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (isOnline)
              {
                setState(() {
                  if(searchValue != "" && isSearchOpen == true)
                  {
                    searchValue = "";
                    searchController.text = "";

                    fetchLeadList(true);
                  }
                  isSearchOpen = !isSearchOpen;
                });
              }
              else
              {
                noInterNet(context);
              }
            },
            child: Image.asset(isSearchOpen ? "assets/images/ic_search_close.png" : "assets/images/ic_search.png", height: 24, width: 24, color: black,),
          ),
          Gap(12),
        ],
      ),
      body:!isOnline ? MyNoInternetWidget(() {}) : RefreshIndicator(
        onRefresh: _refresh,
        color: brandColor,
        child:
        Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollViewController,
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Container(
                    padding: const EdgeInsets.only(top: 16, bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                       Container(
                         height: 45,
                         margin: const EdgeInsets.only(bottom: 10),
                         child: SingleChildScrollView(
                           physics: BouncingScrollPhysics(),
                           padding: const EdgeInsets.only(left: 8, right: 8),
                           scrollDirection: Axis.horizontal,
                           child: Row(
                             mainAxisSize: MainAxisSize.min,
                             children: [
                               GestureDetector(
                                 behavior: HitTestBehavior.opaque,
                                 onTap: () {
                                   openDialog(1);
                                 },
                                 child: getFilterChip(
                                   selectedType,
                                   "Select Type",
                                   () {
                                     setState(() {
                                       selectedType = "Select Type";
                                       selectedTypeId = "";
                                     });
                                     fetchLeadList(true);
                                   },
                                 ),
                               ),

                               GestureDetector(
                                 behavior: HitTestBehavior.opaque,
                                 onTap: () {
                                   openDialog(2);
                                 },
                                 child: getFilterChip(
                                   selectedPriority,
                                   "Select Priority",
                                   () {
                                     setState(() {
                                       selectedPriorityId = "";
                                       selectedPriority = "Select Priority";
                                     });
                                     fetchLeadList(true);
                                   },
                                 ),
                               ),

                               GestureDetector(
                                 behavior: HitTestBehavior.opaque,
                                 onTap: () {
                                   openDialog(3);
                                 },
                                 child: getFilterChip(
                                   selectedStatus,
                                   "Select Status",
                                   () {
                                     setState(() {
                                       selectedStatusId = "";
                                       selectedStatus = "Select Status";
                                     });
                                     fetchLeadList(true);
                                   },
                                 ),
                               ),
                             ],
                           ),
                         ),
                       ),

                        Visibility(
                          visible: isSearchOpen,
                          child: searchView(),
                        ),

                        isLoading ?
                        Container(
                          padding: const EdgeInsets.only(left: 16, right: 16),
                          child: leadLoading(),
                        ) :
                        listLeadData.isEmpty ?
                        Container(
                          padding: const EdgeInsets.only(left: 16, right: 16),
                          height: MediaQuery.of(context).size.height * 0.70,
                          child: Center(
                            child: NoDataWidget(message: "No Lead Data Found", image: "assets/images/ic_leads_in_active.png"),
                          ),
                        ) :
                        Padding(
                          padding: const EdgeInsets.only(left: 16, right: 16),
                          child: ListView.builder(
                            itemCount: listLeadData.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.only(bottom: 100),
                            itemBuilder: (context, index) {

                              var listData = listLeadData[index];

                              return GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () async{

                                  var value = await Navigator.push(context, MaterialPageRoute(builder: (context) => LeadDetailScreen(listData.id ?? ""),));
                                  if (value == "success")
                                  {
                                    fetchLeadList(true);
                                  }
                                },
                                child: Container(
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
                                              toDisplayCase(listData.name ?? ""),
                                              style: getBoldTextStyle(fontSize: 16, color: black),
                                            ),
                                          ),
                                          const Gap(10),
                                          GestureDetector(
                                            behavior: HitTestBehavior.opaque,
                                            onTap: () {
                                              openChangeStatusDialog(listData);
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: getPriorityColor(listData.priority ?? "").withValues(alpha: 0.1),
                                                borderRadius: BorderRadius.circular(20),
                                              ),
                                              padding: const EdgeInsets.only(left: 12, right: 12, top: 4, bottom: 4),
                                              margin: const EdgeInsets.only(right: 4),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    "${listData.priority}",
                                                    style: getMediumTextStyle(fontSize: 12, color: getPriorityColor(listData.priority ?? "")),
                                                  ),
                                                  const Gap(10),
                                                  Image.asset("assets/images/ic_down.png", height: 16, width: 16, color: getPriorityColor(listData.priority ?? ""),)
                                                ],
                                              ),
                                            ),
                                          ),
                                          CommonPopupMenu(
                                            items: [
                                              CommonMenuItem(value: 1, title: "Edit Lead", color: brandColor),
                                              CommonMenuItem(value: -1, title: ""),
                                              CommonMenuItem(value: 2, title: "Delete", color: red),
                                            ],
                                            onSelected: (value) async{
                                              if (value == 1)
                                              {
                                                _redirectToAdd(listData, true);
                                              }
                                              else if(value == 2)
                                              {
                                                openDeleteDialog(listData);
                                              }
                                            },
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
                                                  getStatusName("${listData.status}"),
                                                  style: getMediumTextStyle(fontSize: 12, color: getStatusColor("${listData.status}")),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    " - Lead (${universalDateConverter("dd-MMM-yyyy", "dd MMM, yyyy", "${listData.createdAt}")})",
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
                                              listData.email ?? "",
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
                                              listData.contactNo ?? "",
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
                                              "${listData.address ?? ""}, ${listData.city}, ${listData.state} - ${listData.zipcode}",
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
                                              "Type : ${listData.type ?? ""}",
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
                                              listData.remarks ?? "",
                                              style: getMediumTextStyle(fontSize: 12, color: blackLight),
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: isLoadingMore,
                child: LoadingMoreWidget()
              )
            ],
          ),
      ),
      floatingActionButton: Container(
        margin: EdgeInsets.only(right: 10, bottom: 62),
        child: FloatingActionButton(
            onPressed: () {
              _redirectToAdd(LeadListData(), false);
            },
            heroTag: "add_lead",
            backgroundColor: brandColor,
            child: Image.asset("assets/images/ic_add.png", height: 20, width: 20, color: white,)
        ),
      ),
    );
  }

  Future<void> _refresh() async{
    await fetchLeadList(true);
  }

  _redirectToAdd(LeadListData getSet, bool isFromEdit) async{
    var value = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddLeadScreen(getSet, isFromEdit),));
    if (value == "success")
    {
      fetchLeadList(true);
    }
  }

  Widget searchView() {
    return Container(
      height: 50,
      margin: EdgeInsets.only(bottom: 10, left: 16, right: 16),
      child: commonSearchTextField(
        searchController,
        "Search...",
        //on change
        (value) {
          if (value.isEmpty)
          {
            setState(() {
              searchValue = "";
              searchController.clear();
            });
            // call api
            fetchLeadList(true);
          }
          else
          {
            setState(() {});
          }
        },
        // on submit
        (value) {
          if (value.isNotEmpty)
          {
            setState(() {
              searchValue = value;
              searchController.text = value;
            });
            // call api
            fetchLeadList(true);
          }
        },
        //close clear
        () {
          hideKeyboard(context);
          if (searchController.value.text.isNotEmpty) {
            setState(() {
              searchValue = "";
              searchController.text = "";
            });

            if (isOnline)
            {
              // call api
              fetchLeadList(true);
            }
            else
            {
              noInterNet(context);
            }
          }
          else
          {
            setState(() {
              searchValue = "";
              searchController.text = "";
            });
          }
        },
      ),
    );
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

  String getServiceName(String service) {
    String serviceName = "";
    if(service == "new_install")
    {
      serviceName = "New Install";
    }
    else if(service == "ac_service")
    {
      serviceName = "AC Service";
    }
    else if(service == "ac_jet_service")
    {
      serviceName = "Ac Jet Service";
    }
    else if(service == "maintenance")
    {
      serviceName = "Maintenance";
    }
    else if(service == "repair")
    {
      serviceName = "Repair";
    }
    return serviceName;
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

  openChangeStatusDialog(LeadListData getSet){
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

  openDialog(int isFor){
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
                  getBottomSheetHeaderWithoutButton(context, isFor == 1 ? "Select Type" : isFor == 2 ? "Select Priority" : "Select Status"),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: isFor == 1 ? listServiceData.length : isFor == 2 ? listLeadPriority.length : listLeadStatus.length,
                      physics: BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(0),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {

                            if(isFor == 1)
                            {
                              setState(() {
                                selectedType = listServiceData[index].name ?? "";
                                selectedTypeId = listServiceData[index].serviceId ?? "";
                              });
                            }
                            else if(isFor == 2)
                            {
                              setState(() {
                                selectedPriority = listLeadPriority[index].displayValue;
                                selectedPriorityId = listLeadPriority[index].passValue;
                              });
                            }
                            else if(isFor == 3)
                            {
                              setState(() {
                                selectedStatus = listLeadStatus[index].displayValue;
                                selectedStatusId = listLeadStatus[index].passValue;
                              });
                            }
                            fetchLeadList(true);
                            Navigator.pop(context);
                          },
                          child: isFor == 1 ?
                          getBottomSheetItemWithoutSelection(listServiceData[index].name ?? "", selectedType == "${listServiceData[index].name}", false) :
                          isFor == 2 ?
                          getBottomSheetItemWithoutSelection(listLeadPriority[index].displayValue, selectedPriorityId == listLeadPriority[index].passValue, false) :
                          getBottomSheetItemWithoutSelection(listLeadStatus[index].displayValue, selectedStatusId == listLeadStatus[index].passValue, false),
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

  openDeleteDialog(LeadListData getSet){
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12))),
      builder: (BuildContext context) {
        bool isDeleteLoading = false;

        return SafeArea(
          child: StatefulBuilder(
            builder: (context, setStateSheet) {
              return Wrap(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)), color: white),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        getBottomSheetHeaderWithoutButton(context, "Delete Lead"),
                        Text(
                          "Are you sure you want to delete lead?",
                          style: getMediumTextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        const Gap(20),
                        Row(
                          children: [
                            Expanded(
                              child: getCommonButton(
                                  "Cancel",
                                  false,
                                  () {
                                    Navigator.pop(context);
                                  },
                              ),
                            ),
                            const Gap(20),
                            Expanded(
                              child: getCommonButton(
                                  "Delete",
                                  isDeleteLoading,
                                  () async{
                                    setStateSheet(() {
                                      isDeleteLoading = true;
                                    });
                                    await deleteLead(getSet.id ?? "");
                                    Navigator.pop(context);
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
          ),
        );
      },
    );
  }

  fetchServiceList() async{
    if(isOnline)
    {
      try
      {
        setState(() {
          isServiceDataLoading = true;
        });

        HttpWithMiddleware http = logger();
        final Map<String, String> jsonBody = {
          "page": "0",
          "limit": "",
        };

        final url = Uri.parse(apiUrl + apiServiceList,);

        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = ServiceScreenResponseModel.fromJson(user);

        if(statusCode == 200 && dataResponse.success == 1)
        {
          listServiceData = dataResponse.serviceData ?? [];
        }
        else
        {
          listServiceData = [];
        }
        print("Display service data length : ${listServiceData.length}");

        setState(() {
          isServiceDataLoading = false;
        });
      }
      catch(e)
      {
        print("Failed to fetch service list : $e");
      }
    }
    else
    {
      noInterNet(context);
    }
  }

  deleteLead(String leadId) async{
    if(isOnline)
    {
      HttpWithMiddleware http = logger();
      final url = Uri.parse(apiLeadDelete);

      Map<String, String> jsonBody = {
        "id": leadId
      };

      final response = await http.post(url, body: jsonBody, headers: {"Authorization": getToken()});
      final statusCode = response.statusCode;
      final body = response.body;
      Map<String, dynamic> user = jsonDecode(body);
      var dataResponse = CommonResponseModel.fromJson(user);

      if(statusCode == 200 && dataResponse.success == 1)
      {
        showToast(dataResponse.message, context);
        fetchLeadList(true);
      }
      else
      {
        showToast(dataResponse.message, context);
      }
    }
    else
    {
      noInterNet(context);
    }
  }

  changeStatus(LeadListData getSet, String status) async{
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
        showToast(dataResponse.message, context);
        getSet.priority = status;
        setState(() {});
      }
      else
      {
        showToast(dataResponse.message, context);
        print("success code is 0");
      }

    }
    else
    {
      noInterNet(context);
    }
  }

  fetchLeadList(bool isFirstTime) async{
    if(isOnline)
    {
      try
      {
        if(isFirstTime)
        {
          setState(() {
            isLoading = true;
            isLoadingMore = false;
            isLastPage = false;
            pageIndex = 0;
            listLeadData = [];
          });
        }

        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiLeadList);

        final Map<String, String> jsonBody = {
          "page": pageIndex.toString(),
          "limit": pageResult.toString(),
          "status": selectedStatusId,
          "priority": selectedPriorityId,
          "type": selectedTypeId,
          "search": searchValue
        };

        final response = await http.post(body: jsonBody, url, headers: {"Authorization": getToken()});
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = LeadListResponseModel.fromJson(user);

        if(statusCode == 200 && dataResponse.success == 1)
        {
          totalRecord = "${dataResponse.totalRecords}";
          if(dataResponse.leadListData?.isNotEmpty ?? false)
          {
            List<LeadListData>? tempList = [];
            tempList = dataResponse.leadListData;
            listLeadData.addAll(tempList ?? []);

            if(tempList?.isNotEmpty ?? false)
            {
              pageIndex += 1;
              if((tempList?.isEmpty ?? false) || (tempList?.length ?? 0) % pageResult != 0)
              {
                setState(() {
                  isLastPage = true;
                });
              }
            }
          }
          else
          {
            listLeadData = [];
          }

          print("Display lead list length : ${listLeadData.length}");

          setState(() {
            isLoading = false;
            isLoadingMore = false;
          });
        }
        else
        {
          showToast(dataResponse.message, context);
          setState(() {
            listLeadData = [];
            totalRecord = "0";
            isLoading = false;
            isLoadingMore = false;
          });
        }

        setState(() {
          isLoading = false;
          isLoadingMore = false;
        });

      }
      catch(e)
      {
        print("Failed to fetch lead list : $e");
        if(mounted)
        {
          setState(() {
            isLoading = false;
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
    widget as LeadListScreen;
  }

}
