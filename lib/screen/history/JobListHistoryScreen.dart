import 'dart:convert';

import 'package:ac_service/model/history/HistoryScreenResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/jobs/JobDetailScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/loading_more.dart';
import '../../widgets/no_data.dart';
import '../../widgets/no_internet.dart';
import '../../widgets/placeholder_tile.dart';

class CompletedJobListScreen extends StatefulWidget {
  const CompletedJobListScreen({super.key});

  @override
  BaseState<CompletedJobListScreen> createState() =>_CompletedJobListScreenState();
}

class _CompletedJobListScreenState extends BaseState<CompletedJobListScreen> {
  bool isLoading = false;
  bool isLoadingMore = false;
  bool isLastPage = false;
  bool isScrollingDown = false;
  bool isSearchOpen = false;


  int pageIndex = 0;
  final int pageResult = 20;

  List<HistoryData> listHistory = [];

  ScrollController _scrollViewController = ScrollController();
  TextEditingController searchController = TextEditingController();



  @override
  void initState() {
    _fetchHistoryList(true);
    _scrollViewController = ScrollController();
    _scrollViewController.addListener(() {
      if (_scrollViewController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        if (!isScrollingDown) {
          isScrollingDown = true;
          setState(() {});
        }
      }

      if (_scrollViewController.position.userScrollDirection ==
          ScrollDirection.forward) {
        if (isScrollingDown) {
          isScrollingDown = false;
          setState(() {});
        }
      }
      pagination();
    });
    super.initState();
  }

  void pagination() {
    if (!isLastPage && !isLoadingMore && listHistory.isNotEmpty) {
      if (_scrollViewController.position.pixels ==
          _scrollViewController.position.maxScrollExtent) {
        setState(() {
          isLoadingMore = true;
          _fetchHistoryList(false);
        });
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
          child: getBackArrow(),
        ),
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        title: getTitle('job history'.toUpperCase()),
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
                      _fetchHistoryList(true);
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
          ]
      ),
      body: isOnline
          ? RefreshIndicator(
           onRefresh: _refresh,
           color: brandColor,
            child: Column(
              children: [
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scrollViewController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          Visibility(
                            visible: isSearchOpen &&  isLoading == false,
                            child: searchView(),
                          ),
                          isLoading ?
                          listLoadingPlaceholder() :
                          listHistory.isEmpty ?
                          Container(
                            padding: const EdgeInsets.only(left: 16, right: 16),
                            height: MediaQuery.of(context).size.height * 0.70,
                            child: Center(
                              child: NoDataWidget(message: "No Job History Data Found", image: "assets/images/ic_service.png"),
                            ),
                          )
                          :
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child:
                            ListView.builder(
                              itemCount: listHistory.length,
                              physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                              itemBuilder: (context, index) {

                                final list = listHistory[index];

                                return GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () {
                                    startActivity(context, JobDetailScreen(jobId: list.jobId ?? ""));
                                  },
                                  child: Container(
                                    padding: EdgeInsets.only(top: 6,bottom: 10, left: 16,right: 16),
                                    margin: EdgeInsets.only(top: 8,bottom: 8, left: 16,right: 16),
                                    decoration: getCommonCard(),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(list.name == "" ? "-" : list.name ?? "-",style: getSemiBoldTextStyle(fontSize: 16,),),
                                            ),
                                            Container(
                                              padding: const EdgeInsets.only(
                                                top: 4,
                                                bottom: 4,
                                                left: 8,
                                                right: 8,
                                              ),
                                              margin: const EdgeInsets.only(
                                                top: 4,
                                                bottom: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: getColorWithStatus(list.status ?? "").withValues(alpha: 0.1),
                                                borderRadius: BorderRadius.circular(
                                                  kButtonCornerRadius,
                                                ),
                                              ),
                                              child: Text(
                                                list.status ?? "",
                                                style: getMediumTextStyle(
                                                  color: getColorWithStatus(list.status ?? ""),
                                                ),
                                              ),
                                            ),
                                            // getCommonPopMenuButton(
                                            //   isShowEditeOption: false,
                                            //   onSelected: (value) async {
                                            //     if (value == "delete") {
                                            //
                                            //     }
                                            //   },
                                            // ),
                                          ],
                                        ),
                                        commonIconAndValueBuild("ic_call",list.contactNo == "" ? "-" : list.contactNo ?? "-"),
                                        Gap(10),
                                        commonIconAndValueBuild("ic_rupee",list.amount == "" ? "-" : list.amount ?? "-"),
                                        Gap(10),
                                        commonIconAndValueBuild("ic_service",list.serviceType == "" ? "-" : list.serviceType ?? "-"),
                                        Gap(10),
                                        commonIconAndValueBuild("ic_calendar",list.date == "" ? "-" : getApiDateFormat(list.date ?? "-") ),
                                        Gap(10),
                                        commonIconAndValueBuild("ic_location","${list.address}, ${list.city} - ${list.pincode}"),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Visibility(
                    visible: isLoadingMore,
                    child: LoadingMoreWidget()
                )
              ],
            ),
          )
          : MyNoInternetWidget(() {}),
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
            _fetchHistoryList(true);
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
            _fetchHistoryList(true);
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
              _fetchHistoryList(true);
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

  Future<void> _refresh() async{
    await _fetchHistoryList(true);
  }
  _fetchHistoryList(bool isFirstTime) async {
    if (isOnline) {
      try {
        if (isFirstTime) {
          setState(() {
            isLoading = true;
            isLoadingMore = false;
            isLastPage = false;
            pageIndex = 0;
            listHistory = [];
          });
        }

        HttpWithMiddleware http = logger();
        final Map<String, String> jsonBody = {
          "page": pageIndex.toString(),
          "limit": pageResult.toString(),
          "search": searchController.value.text,
          "tech_id":sessionManager.getUserId(),
        };

        final url = Uri.parse(apiUrl + apiJobHistoryList,);

        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = HistoryScreenResponseModel.fromJson(user);

        print("Display status code : $statusCode");

        if (statusCode == 200 && dataResponse.success == 1) {
          print(dataResponse.historyData);
          if (dataResponse.historyData?.isNotEmpty ?? false) {
            List<HistoryData>? tempList = [];
            tempList = dataResponse.historyData;
            print("tempList  $tempList");
            listHistory.addAll(tempList ?? []);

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
            listHistory = [];
          }

          print("Display job History data length : ${listHistory.length}");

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
        print("Failed to fetch job History data : $error");
      }
    } else {
      noInterNet(context);
    }
  }

  @override
  void castStatefulWidget() {
    widget is CompletedJobListScreen;
  }
}
