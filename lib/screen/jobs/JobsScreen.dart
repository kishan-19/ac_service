import 'dart:async';
import 'dart:convert';

import 'package:ac_service/constant/colors.dart';
import 'package:ac_service/model/CommonResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/jobs/AddNewJobScreen.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:ac_service/widgets/loading_more.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../model/jobs/JobListScreenResponseModel.dart';
import '../../utils/MessageHandler.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/no_data.dart';
import '../../widgets/no_internet.dart';
import '../../widgets/placeholder_tile.dart';
import 'JobDetailScreen.dart';

class JobsScreen extends StatefulWidget {
  const JobsScreen({super.key});

  @override
  BaseState<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends BaseState<JobsScreen> {
  DateTime now = DateTime.now();

  final Handler _handler = Handler();
  StreamSubscription<MessageFromHandler>? _subscription;

  bool isLoading = false;
  bool isLoadingMore = false;
  bool isLastPage = false;
  bool isSearchOpen = false;

  int pageIndex = 0;
  final int pageResult = 20;

  String selectedFilter = "";

  String selectedStatusValue = "";
  String selectedValueForCustomFilter = "";
  String selectedDayInFilterDay = "Today";
  String fromDate = "";
  String toDate = "";
  String paymentStatus = "";
  String totalRecords = "0";

  List<String> filerDayList = [];
  List<JobList> listJobs = [];

  TextEditingController searchController = TextEditingController();
  final ScrollController _scrollViewController = ScrollController();
  final ValueNotifier<bool> isFilterHidden = ValueNotifier(false);

  @override
  void initState() {
    _setValue();
    _fetchJobList(true);

    _scrollViewController.addListener(() {
      if (_scrollViewController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        if (!isFilterHidden.value) {
          isFilterHidden.value = true;
        }
      }

      if (_scrollViewController.position.userScrollDirection ==
          ScrollDirection.forward) {
        if (isFilterHidden.value) {
          isFilterHidden.value = false;
        }
      }
      pagination();
    });
    _subscription = _handler.stream.listen((message) {
      if(message.what == 100){
        print("Received message with what = 100 Approval date ${message.selectedDate} ms ${message.statues}");
        fromDate =message.selectedDate;
        toDate = message.selectedDate;
        selectedValueForCustomFilter = message.selectedDate;
        selectedDayInFilterDay = filerDayList.last;
        selectedFilter = "";
        selectedStatusValue = "";
        isFilterHidden.value = false;
        _fetchJobList(true);
      }else if(message.what == 200){
        print("Received message with what = 200 Approval date ${message.selectedDate} ms ${message.statues}");
        fromDate ="";
        toDate = "";
        selectedValueForCustomFilter = message.selectedDate;
        selectedDayInFilterDay = "All";
        selectedFilter = message.statues;
        selectedStatusValue = message.statues;
        isFilterHidden.value = false;
        _fetchJobList(true);
      }else if(message.what == 101){
        fromDate = "";
        toDate = "";
        selectedFilter = "";
        selectedStatusValue = "";
        selectedValueForCustomFilter = "";
        selectedDayInFilterDay = "Today";
        isFilterHidden.value = false;
        paymentStatus = "";
        _fetchJobList(true);
      }else if(message.what == 500){
        _fetchJobList(true);
      }else if(message.what == 300){
        print("<><> payment ${message.paymentStatues}");
        fromDate = "";
        toDate = "";
        selectedFilter = "";
        selectedStatusValue = "";
        selectedDayInFilterDay = "All";
        paymentStatus = message.paymentStatues;
        isFilterHidden.value = false;
        _fetchJobList(true);
      }
    },);
    super.initState();
  }

  _setValue(){
    filerDayList = ["All","Today","Tomorrow","Yesterday","Last 7 Days","Last 30 Days","This Month","Last Month","Custom range"];
  }

  void pagination() {
    if (!isLastPage && !isLoadingMore && listJobs.isNotEmpty) {
      if (_scrollViewController.position.pixels ==
          _scrollViewController.position.maxScrollExtent) {
        setState(() {
          isLoadingMore = true;
          _fetchJobList(false);
        });
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 16,
        title: getTitle("JOBS (${isLoading ? '0' : totalRecords})"),
        actionsPadding: EdgeInsets.only(right: 16),
        actions: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (isOnline) {
                setState(() {
                  if (searchController.text != "" && isSearchOpen == true) {
                    // searchValue = "";
                    searchController.text = "";
                    _fetchJobList(true);
                  }
                  isSearchOpen = !isSearchOpen;
                });
              } else {
                noInterNet(context);
              }
            } ,
            child: Image.asset(
              isSearchOpen
                  ? "assets/images/ic_search_close.png"
                  : "assets/images/ic_search.png",
              width: 22,
              height: 22,
            ),
          ),
        ],
      ),

      body: isOnline
          ? RefreshIndicator(
           onRefresh: _refresh,
            color: brandColor,
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            ValueListenableBuilder<bool>(
              valueListenable: isFilterHidden,
              builder: (context, hidden, child) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: hidden ? 0 : 48,
                  curve: Curves.easeInOut,
                  child: hidden
                      ? const SizedBox.shrink()
                      : child,
                );
              },
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 8,right: 8),
                child: Row(
                  children: [
                    filterWidget("All", (){
                       openDayFilterDialog();
                    }),
                    const Gap(6),
                    filterWidget('Pending', (){
                      setState(() {
                        if(selectedFilter == "Pending"){
                          selectedStatusValue = selectedFilter = "";
                        }else {
                          selectedFilter = selectedStatusValue = "Pending";
                        }
                        _fetchJobList(true);
                      });
                    }),
                    const Gap(6),
                    filterWidget('In Progress', (){
                      setState(() {
                        if(selectedFilter == "In Progress"){
                          selectedFilter = selectedStatusValue = "";
                        }else {
                          selectedFilter = selectedStatusValue = "In Progress";
                        }
                        _fetchJobList(true);
                      });
                    }),
                    const Gap(6),
                    filterWidget('Completed', (){
                      setState(() {
                        if(selectedFilter == "Completed"){
                          selectedStatusValue = selectedFilter = "";
                        }else {
                        selectedFilter = selectedStatusValue = "Completed";
                        }
                       _fetchJobList(true);
                      });
                    }),
                  ],
                ),
              ),
            ),
            //search widget
            Visibility(
              visible: isSearchOpen &&  isLoading == false,
              child: searchView(),
            ),

            // JOB LIST
            Expanded(
            child: isLoading ?
            listLoadingPlaceholder() :
            listJobs.isEmpty ?
            Center(child: NoDataWidget(image: "assets/images/ic_job_checklist.png",message: "No Jobs Found",)):
            ListView.builder(
              controller: _scrollViewController,
              itemCount: listJobs.length,
              padding: const EdgeInsets.only(bottom: 100),
              physics:const AlwaysScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final list = listJobs[index];
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                    onTap: () async {
                    startActivity(context, JobDetailScreen(jobId: list.jobId ?? "",));
                    },
                  child: Container(
                    padding: EdgeInsets.only(left: 16,right: 10,top: 8,bottom: 16),
                        margin: EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 8),
                        decoration: getCommonCard(),
                    child: Column(
                      children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(list.name == "" ? "-" : list.name ?? "-",style: getSemiBoldTextStyle(fontSize: 16,),),
                          ),
                          const Gap(8),
                          getStatusBadgeWidget(list.status ?? "Pending"),
                          getCommonPopMenuButton(isShowEditeOption: list.status =="Completed" ? false: true,
                            onSelected: (value) async {
                              if (value == "edit") {
                                _redirectToAdd(list,true);
                              }
                              if (value == "delete") {
                                showDeleteConfirmationDialogBottom(
                                  context: context,
                                  list: list,
                                );
                              }
                              },
                          ),
                        ],
                      ),
                        GestureDetector(
                         behavior: HitTestBehavior.opaque,
                         onTap: () {
                           launchDialer(list.contactNo ?? "");
                         },
                        child: commonIconAndValueBuild("ic_call",list.contactNo == "" ? "-":list.contactNo ?? "-"),
                        ),
                        const Gap(10),
                        commonIconAndValueBuild("ic_location","${list.address}, ${list.city} - ${list.pincode}"),
                        const Gap(10),
                        commonIconAndValueBuild("ic_calendar",list.date == "" ? "-": getApiDateFormat(list.date ?? "-"),imageSize: 16),
                        const Gap(10),
                        commonIconAndValueBuild("ic_rupee",list.amount == "" ? "-":list.amount ?? "-"),
                        const Gap(10),
                        commonIconAndValueBuild("ic_service",list.serviceType == "" ? "-":list.serviceType ?? "-"),
                        const Gap(10),
                        commonIconAndValueBuild("ic_ac",list.acType == "" ? "-":list.acType ?? "-",imageSize: 20),
                        const Gap(10),
                        commonIconAndValueBuild("ic_stage",'Type : ${list.jobType == "" ? "-":list.jobType ?? "-"}'),
                        const Gap(10),
                        Visibility(
                            visible: list.jobType?.toLowerCase() == "contract".toLowerCase(),
                            child: Container(
                                margin: EdgeInsets.only(bottom: 10),
                                child: commonIconAndValueBuild("ic_contract",list.contractPeriod != null ?  list.contractPeriod ?? "-" : "-")
                            )
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              "assets/images/ic_rupee.png",
                              height: 18,
                              width: 18,
                            ),
                            const Gap(8),
                            Text(
                              "Status : ",
                              style: TextStyle(
                                color: blackLight,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                list.paymentStatus ?? "",
                                style: TextStyle(
                                  color: getColorWithPaymentStatus(list.paymentStatus ?? ""),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                );
               },
            ),),
            Visibility(
                visible: isLoadingMore,
                child: LoadingMoreWidget()
            )
            ]),
          )
       : MyNoInternetWidget(() {}),

      floatingActionButton: Container(
        margin: EdgeInsets.only(right: 10, bottom: 62),
        child: FloatingActionButton(
          heroTag: "dashboard_screen",
          backgroundColor: brandColor,
          onPressed:()=>_redirectToAdd(JobList(),false),
          child: Image.asset("assets/images/ic_add.png", height: 20, width: 20, color: white,),
        ),
      ),
    );
  }

  Future<void> _refresh() async {
   selectedFilter = "";
   selectedDayInFilterDay = "Today";
   await _fetchJobList(true);
  }

  Future<void> showDeleteConfirmationDialogBottom({
    required BuildContext context,
    required JobList list,
  }) async {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        bool isDeleteLoading = false;

        return StatefulBuilder(builder: (context, setStateSheet){
          return
        Wrap(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  getBottomSheetHeaderWithoutButton(context, "Delete job?"),
                  Text(
                    "Are you sure you want to delete ${list.serviceType} job?",
                    style: getMediumTextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  Gap(16),
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: getCommonButtonWithBorder(
                          "Cancel",
                          false,
                              () => Navigator.pop(context),
                        ),
                      ),
                      Gap(8),
                      Expanded(
                        flex: 5,
                        child: getCommonButton("Delete", isDeleteLoading, (){
                          setStateSheet(() {
                            isDeleteLoading = true;
                          });
                          _deleteJob(list.jobId ?? "");
                          Navigator.pop(context);
                        }),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
        });
      },
    );
  }

  openDayFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                getBottomSheetHeaderWithoutButton(context, "Select Date"),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: filerDayList.length,
                    physics: BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(0),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () async {
                          if(filerDayList.last == filerDayList[index]){
                            Navigator.pop(context);
                            DateTimeRange? pickedRange = await showDateRangePicker(
                              context: context,
                              firstDate: DateTime(2000),
                              lastDate: DateTime(now.year + 2 ),
                            );
                          if(pickedRange != null){
                              setState(() {
                                selectedValueForCustomFilter = "${getCommFormatedDate(pickedRange.start)} To ${getCommFormatedDate(pickedRange.end)}";
                                selectedDayInFilterDay = filerDayList.last;
                                // selectedFilter = "All";
                                fromDate = getCommFormatedDate(pickedRange.start);
                                toDate = getCommFormatedDate(pickedRange.end);
                              });
                          }
                            Navigator.pop(context);
                          }else{
                          setState(() {
                            selectedValueForCustomFilter = "";
                            // selectedFilter = "All";
                            // selectedStatusValue = "";
                           switch(filerDayList[index]){
                             case "All":
                               fromDate = "";
                               toDate = "";
                               selectedDayInFilterDay = filerDayList[index];
                               break;
                             case "Today":
                               fromDate = toDate = getCommFormatedDate(now);
                               selectedDayInFilterDay = filerDayList[index];
                               break;
                             case "Tomorrow":
                               fromDate = toDate =  getCommFormatedDate(now.add(const Duration(days:1)));
                               selectedDayInFilterDay = filerDayList[index];
                               break;
                             case "Yesterday":
                               fromDate = toDate =  getCommFormatedDate(now.subtract(const Duration(days:1)));
                               selectedDayInFilterDay = filerDayList[index];
                               break;
                             case "Last 7 Days":
                               fromDate = getCommFormatedDate(now.subtract(const Duration(days:6)));
                               toDate = getCommFormatedDate(now);
                               selectedDayInFilterDay = filerDayList[index];
                               break;
                             case "Last 30 Days":
                               fromDate = getCommFormatedDate(now.subtract(const Duration(days:29)));
                               toDate = getCommFormatedDate(now);
                               selectedDayInFilterDay = filerDayList[index];
                               break;
                             case "This Month":
                               fromDate = getCommFormatedDate(DateTime(now.year, now.month,1));
                               toDate = getCommFormatedDate(now);
                               selectedDayInFilterDay = filerDayList[index];
                               break;
                             case "Last Month":
                               fromDate = getCommFormatedDate(DateTime(now.year, now.month - 1,1));
                               toDate = getCommFormatedDate(DateTime(now.year, now.month,0));
                               selectedDayInFilterDay = filerDayList[index];
                               break;
                           }
                           });
                           Navigator.pop(context);
                          _fetchJobList(true);
                         }
                          },
                        child: getBottomSheetItemWithoutSelection(
                          filerDayList[index],
                          selectedDayInFilterDay == filerDayList[index],
                          false,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget searchView() {
    return Container(
      height: 50,
      margin: EdgeInsets.only(left: 16,right: 16),
      child: commonSearchTextField(
        searchController,
        "Search here...",
        //on change
            (value) {
          if (value.isEmpty) {
            setState(() {
              // searchValue = "";
              searchController.clear();
            });
            // call api
            _fetchJobList(true);
          } else {
            setState(() {});
          }
        },
        // on submit
            (value) {
          if (value.isNotEmpty) {
            setState(() {
              searchController.text = value;
            });
            // call api
            _fetchJobList(true);
          }
        },
        //close clear
            () {
          hideKeyboard(context);
          if (searchController.value.text.isNotEmpty) {
            setState(() {
              // searchValue = "";
              searchController.text = "";
            });

            if (isOnline) {
              // call api
              _fetchJobList(true);
            } else {
              noInterNet(context);
            }
          } else {
            setState(() {
              // searchValue = "";
              searchController.text = "";
            });
          }
        },
      ),
    );
  }

  Container getStatusBadgeWidget(String text) {
    return Container(
      padding: EdgeInsets.only(left: 8,right: 8,top: 4,bottom: 4),
      decoration: BoxDecoration(
        color: getColorWithStatus(text).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(kButtonCornerRadius),
      ),
      child: Text(
        text,
        style: getMediumTextStyle(color: getColorWithStatus(text)),
      ),
    );
  }

  Color getColorWithStatus(String status) {
    Color color = black;
    if (status == "Pending") {
      color = pendingColor;
    } else if (status == "In Progress") {
      color = inProgressColor;
    } else if (status == "Completed") {
      color = completedColor;
    }
    return color;
  }

  Color getColorWithPaymentStatus(String status) {
    Color color = black;
    if (status == "Partially Paid") {
      color = inProgressColor;
    } else if (status == "Paid") {
      color = completedFont;
    } else if (status == "Pending") {
      color = pendingColor;
    } else {
      color = gray;
    }
    return color;
  }

  Widget filterWidget(String text,VoidCallback onTab) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap:  isLoading ? null : onTab,
      child: Container(
        padding: EdgeInsets.only(left: 12,right: 12, top: 5,bottom: 5),
        decoration: BoxDecoration(
          color: selectedFilter == text || text == "All" ? brandColor.withValues(alpha: 0.2) : white,
          borderRadius: BorderRadius.circular(kButtonCornerRadius),
          border: Border.all(width: 1, color:selectedFilter == text || text == "All" ? brandColor.withValues(alpha: 0.2) : borderGray),
        ),
        child: Text(text == "All" ? selectedValueForCustomFilter == "" ? selectedDayInFilterDay : selectedValueForCustomFilter : text,
          style: getRegularTextStyle(fontSize: 14,color: black,fontWeight: selectedFilter == text || text == "All" ? FontWeight.w500 : FontWeight.w400),)
      ),
    );
  }

  _redirectToAdd(JobList getSet, bool isFromEdit) async {
    var value = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddNewJobScreen(isEdit: isFromEdit,getSet: getSet,),
      ),
    );
    if (value == "success") {
      _fetchJobList(true);
      _handler.sendMessage(MessageFromHandler(600,));
    }
  }


  _deleteJob(String jobId) async {
    if (isOnline) {
      HttpWithMiddleware http = logger();

      Map<String, String> jsonBody = {
          "job_id": jobId,
        };

      final url = Uri.parse(apiUrl + apiDeleteJob);

      final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
      final statusCode = response.statusCode;
      final body = response.body;
      Map<String, dynamic> user = jsonDecode(body);
      var dataResponse = CommonResponseModel.fromJson(user);

      if (statusCode == 200 && dataResponse.success == 1) {
        showToast(dataResponse.message, context);
        _handler.sendMessage(MessageFromHandler(600));
            _fetchJobList(true);

      } else {
        showToast(dataResponse.message, context);
      }
    } else {
      noInterNet(context);
    }
  }

  _fetchJobList(bool isFirstTime) async {
    if (isOnline) {
      try {
        if (isFirstTime) {
          setState(() {
            isLoading = true;
            isLoadingMore = false;
            isLastPage = false;
            pageIndex = 0;
            listJobs = [];
          });
        }

        HttpWithMiddleware http = logger();
        final Map<String, String> jsonBody = {
          "page": pageIndex.toString(),
          "limit": pageResult.toString(),
          "search": searchController.value.text,
          "from_date":fromDate,
          "to_date":toDate,
          "status":selectedStatusValue,
          "payment_status":paymentStatus,
        };

        final url = Uri.parse(apiUrl + apiJobList,);

        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = JobListScreenResponseModel.fromJson(user);

        print("Display status code : $statusCode");
                totalRecords = dataResponse.totalRecords ?? "0";
        if (statusCode == 200 && dataResponse.success == 1) {
          if (dataResponse.jobList?.isNotEmpty ?? false) {
            List<JobList>? tempList = [];
            tempList = dataResponse.jobList;
            listJobs.addAll(tempList ?? []);

            if (tempList?.isNotEmpty ?? false) {
              pageIndex += 1;
              if ((tempList?.isEmpty ?? false) ||
                  (tempList?.length ?? 0) % pageResult != 0) {
                setState(() {
                  isLastPage = true;
                });
              }
            }
          } else {
            listJobs = [];
          }

          print("Display job data length : ${listJobs.length}");

          setState(() {
            isLoading = false;
            isLoadingMore = false;
          });
        } else {
          showToast(dataResponse.message, context);
          setState(() {
            isLoading = false;
            isLoadingMore = false;
          });
        }
      } catch (error) {
        if (mounted) {
          setState(() {
            isLoading = false;
            isLoadingMore = false;
          });
        }
        print("Failed to fetch  job data : $error");
      }
    } else {
      noInterNet(context);
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _scrollViewController.dispose();
    searchController.dispose();
    isFilterHidden.dispose();
    super.dispose();
  }

  @override
  void castStatefulWidget() {
    widget is JobsScreen;
  }
}
