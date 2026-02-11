import 'dart:convert';

import 'package:ac_service/model/services/serviceScreenResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/services/AddServiceScreen.dart';
import 'package:ac_service/widgets/no_internet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonResponseModel.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/loading_more.dart';
import '../../widgets/no_data.dart';
import '../../widgets/placeholder_tile.dart';

class ServicesListScreen extends StatefulWidget {
  const ServicesListScreen({super.key});

  @override
  BaseState<ServicesListScreen> createState() => _ServicesListScreenState();
}

class _ServicesListScreenState extends BaseState<ServicesListScreen> {
  bool isLoading = false;
  bool isLoadingMore = false;
  bool isLastPage = false;
  bool isScrollingDown = false;
  bool isSearchOpen = false;


  int pageIndex = 0;
  final int pageResult = 20;

  List<ServiceData> servicesList = [];

   ScrollController _scrollViewController = ScrollController();
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    _fetchServiceList(true);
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
    if (!isLastPage && !isLoadingMore && servicesList.isNotEmpty) {
      if (_scrollViewController.position.pixels ==
          _scrollViewController.position.maxScrollExtent) {
        setState(() {
          isLoadingMore = true;
          _fetchServiceList(false);
        });
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
          child: getBackArrow(),
        ),
        title: getTitle("Services".toUpperCase()),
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
                _fetchServiceList(true);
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
      ]),
      body: isOnline
          ? RefreshIndicator(
             onRefresh: _refresh,
             color: brandColor,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    controller: _scrollViewController,
                    child: Column(
                      children: [
                        Visibility(
                          visible: isSearchOpen &&  isLoading == false,
                          child: searchView(),
                        ),
                        const Gap(8),
                        isLoading ?
                        smallBannerLoadingPlaceholder() :
                        servicesList.isEmpty ?
                        Container(
                          padding: const EdgeInsets.only(left: 16, right: 16),
                          height: MediaQuery.of(context).size.height * 0.70,
                          child: Center(
                            child: NoDataWidget(message: "No service Data Found", image: "assets/images/ic_service.png"),
                          ),
                        )
                            :
                        ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            itemCount: servicesList.length,
                            physics:const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final item = servicesList[index];
                              return Container(
                                padding: EdgeInsets.only(left: 12),
                                margin: EdgeInsets.symmetric(vertical: 4),
                                decoration: getCommonCard(),
                                child: Row(
                                  children: [
                                    Expanded(child: Text(item.name == "" ?   "-": item.name ?? "-", style: getMediumTextStyle())),
                                    getCommonPopMenuButton(
                                      onSelected: (value) async {
                                        if (value == "edit") {
                                          _redirectToAdd(item,true);
                                        }
                                        if (value == "delete") {
                                          showDeleteConfirmationDialogBottom(context: context,list: item);
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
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
      floatingActionButton: Container(
        margin: EdgeInsets.only(right: 10, bottom: 10),
        child: FloatingActionButton(
          heroTag: "service_list",
          onPressed: () => _redirectToAdd(ServiceData(),false),
          backgroundColor: brandColor,
          child:Image.asset("assets/images/ic_add.png", height: 20, width: 20, color: white,),
        ),
      ),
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
            _fetchServiceList(true);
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
            _fetchServiceList(true);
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
              _fetchServiceList(true);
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

  _redirectToAdd(ServiceData getSet, bool isFromEdit) async {
    var value = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddServiceScreen(isEdit: isFromEdit,getSet: getSet,),
      ),
    );
    if (value == "success") {
      _fetchServiceList(true);
    }
  }

  _fetchServiceList(bool isFirstTime) async {
    if (isOnline) {
      try {
        if (isFirstTime) {
          setState(() {
            isLoading = true;
            isLoadingMore = false;
            isLastPage = false;
            pageIndex = 0;
            servicesList = [];
          });
        }

        HttpWithMiddleware http = logger();
        final Map<String, String> jsonBody = {
          "page": pageIndex.toString(),
          "limit": pageResult.toString(),
          "search": searchController.value.text,
        };

        final url = Uri.parse(apiUrl + apiServiceList,);

        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = ServiceScreenResponseModel.fromJson(user);

        print("Display status code : $statusCode");

        if (statusCode == 200 && dataResponse.success == 1) {
          print(dataResponse.serviceData);
          if (dataResponse.serviceData?.isNotEmpty ?? false) {
            List<ServiceData>? tempList = [];
            tempList = dataResponse.serviceData;
            print("tempList  $tempList");
            servicesList.addAll(tempList ?? []);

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
            servicesList = [];
          }

          print("Display service data length : ${servicesList.length}");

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
        print("Failed to fetch service data : $error");
      }
    } else {
      noInterNet(context);
    }
  }
  Future<void> _refresh() async{
    await _fetchServiceList(true);
  }

  Future<void> showDeleteConfirmationDialogBottom({
    required BuildContext context,
    required ServiceData list,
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
                      getBottomSheetHeaderWithoutButton(context, "Delete service?"),
                      Text(
                        "Are you sure you want to delete ${list.name} service?",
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
                              _deleteService(list.serviceId ?? "");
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

  _deleteService(String serviceId) async {
    if (isOnline) {
      HttpWithMiddleware http = logger();

      Map<String, String> jsonBody = {
        "service_id": serviceId,
      };

      final url = Uri.parse(apiUrl + apiDeleteService);

      final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
      final statusCode = response.statusCode;
      final body = response.body;
      Map<String, dynamic> user = jsonDecode(body);
      var dataResponse = CommonResponseModel.fromJson(user);

      if (statusCode == 200 && dataResponse.success == 1) {
        showToast(dataResponse.message, context);
        _fetchServiceList(true);

      } else {
        showToast(dataResponse.message, context);
      }
    } else {
      noInterNet(context);
    }
  }

  @override
  void castStatefulWidget() {
    widget is ServicesListScreen;
  }
}
