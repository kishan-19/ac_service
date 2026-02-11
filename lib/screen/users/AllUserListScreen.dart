import 'dart:convert';

import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/users/addUserScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonResponseModel.dart';
import '../../model/technician/TechnicianScreenResponseModel.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/loading_more.dart';
import '../../widgets/no_data.dart';
import '../../widgets/no_internet.dart';
import '../../widgets/placeholder_tile.dart';

class AllUserListScreen extends StatefulWidget {
  const AllUserListScreen({super.key});

  @override
  BaseState<AllUserListScreen> createState() => _AllUserListScreenState();
}

class _AllUserListScreenState extends BaseState<AllUserListScreen> {

  bool isLoading = false;
  bool isLoadingMore = false;
  bool isLastPage = false;
  bool isScrollingDown = false;
  bool isSearchOpen = false;

  int pageIndex = 0;
  final int pageResult = 20;

  String totalRecords = "0";

  List<TechnicianData>  listUser = [];


  ScrollController _scrollViewController = ScrollController();
  TextEditingController searchController = TextEditingController();


  @override
  void initState() {
    _fetchUserList(true);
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
    if (!isLastPage && !isLoadingMore && listUser.isNotEmpty) {
      if (_scrollViewController.position.pixels ==
          _scrollViewController.position.maxScrollExtent) {
        setState(() {
          isLoadingMore = true;
          _fetchUserList(false);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: white,
          elevation: 0,
          centerTitle: false,
          title: getTitle("USERS ($totalRecords)"),
          titleSpacing: 16,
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
                      _fetchUserList(true);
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
        body: isOnline ?
        RefreshIndicator(
          onRefresh: _refresh,
          color: brandColor,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollViewController,
                  physics:const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      Visibility(
                        visible: isSearchOpen &&  isLoading == false,
                        child: searchView(),
                      ),
                      isLoading ?
                      detailsLoadingPlaceholder() :
                      listUser.isEmpty ?
                      Container(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        height: MediaQuery.of(context).size.height * 0.70,
                        child: Center(
                          child: NoDataWidget(message: "No User Data Found", image: "assets/images/ic_user_icon.png"),
                        ),
                      )
                          :
                      ListView.builder(
                        itemCount: listUser.length,
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 100),
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final list = listUser[index];
                          return Container(
                            padding: EdgeInsets.only(left: 16,right: 16,top: 6,bottom: 10),
                            margin: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 16,
                            ),
                            decoration: getCommonCard(),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(list.name ?? "-",style: getSemiBoldTextStyle(fontSize: 16,),),
                                    ),
                                     Container(
                                       padding: EdgeInsets.only(left: 8,right: 8,top: 4,bottom: 4),
                                       decoration: BoxDecoration(
                                         color: getColorWithUserRole(list.roleId ?? "").withValues(alpha: 0.1),
                                         borderRadius: BorderRadius.circular(contentSize),
                                       ),
                                       child: Text(
                                         list.roleName ?? '',
                                         style: getMediumTextStyle(color: getColorWithUserRole(list.roleId ?? "")),
                                       ),
                                     ),
                                    getCommonPopMenuButton(
                                      onSelected: (value) async {
                                        if (value == "edit") {
                                          _redirectToAdd(list,true);
                                        }
                                        if (value == "delete") {
                                          showDeleteConfirmationDialogBottom(context: context,list: list);
                                        }
                                      },
                                    ),
                                  ],
                                ),
                                commonIconAndValueBuild("ic_call",list.contactNo == "" ?  "-" :list.contactNo ?? "-"),
                                const Gap(10),
                                commonIconAndValueBuild("ic_email",list.email == "" ?  "-" :list.email ?? "-"),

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
            heroTag: "add_users",
            onPressed: () => _redirectToAdd(TechnicianData(),false),
            backgroundColor: brandColor,
            child: Image.asset("assets/images/ic_add.png", height: 20, width: 20, color: white,),
          ),
        ),
      ),
    );
  }
  Future<void> _refresh() async{
    await _fetchUserList(true);
  }

  _redirectToAdd(TechnicianData getSet, bool isFromEdit) async {
    var value = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddUserScreen(isEdit: isFromEdit,getSet: getSet,),
      ),
    );
    if (value == "success") {
      _fetchUserList(true);
    }
  }

  Color getColorWithUserRole(String id) {
    Color color = black;
    if (id == "2") {
      color = pendingColor;
    } else if (id == "1") {
      color = inProgressColor;
    } else if (id == "3") {
      color = completedColor;
    }
    return color;
  }

  Widget searchView() {
    return Container(
      height: 50,
      margin: EdgeInsets.only(left: 16,right: 16,bottom: 10),
      child: commonSearchTextField(
        searchController,
        "Search here...",
        //on change
            (value) {
          if (value.isEmpty) {
            setState(() {
              searchController.clear();
            });
            // call api
            _fetchUserList(true);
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
            _fetchUserList(true);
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
              _fetchUserList(true);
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

  Future<void> showDeleteConfirmationDialogBottom({
    required BuildContext context,
    required TechnicianData list,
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
                      getBottomSheetHeaderWithoutButton(context, "Delete User?"),
                      Text(
                        "Are you sure you want to delete ${list.name} User?",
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
                              _deleteService(list.userId ?? "");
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

  _deleteService(String userId) async {
    if (isOnline) {
      HttpWithMiddleware http = logger();

      Map<String, String> jsonBody = {
        "user_id": userId,
      };

      final url = Uri.parse(apiUrl + apiDeleteUser);

      final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
      final statusCode = response.statusCode;
      final body = response.body;
      Map<String, dynamic> user = jsonDecode(body);
      var dataResponse = CommonResponseModel.fromJson(user);

      if (statusCode == 200 && dataResponse.success == 1) {
        showToast(dataResponse.message, context);
        _fetchUserList(true);
      } else {
        showToast(dataResponse.message, context);
      }
    } else {
      noInterNet(context);
    }
  }


  _fetchUserList(bool isFirstTime) async {
    if (isOnline) {
      try {
        if (isFirstTime) {
          setState(() {
            isLoading = true;
            isLoadingMore = false;
            isLastPage = false;
            pageIndex = 0;
            listUser = [];
          });
        }

        HttpWithMiddleware http = logger();
        final Map<String, String> jsonBody = {
          "page": pageIndex.toString(),
          "limit": pageResult.toString(),
          "search":searchController.text,
        };

        final url = Uri.parse(apiUrl + apiUserList,);

        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = TechnicianScreenResponseModel.fromJson(user);

        print("Display status code : $statusCode");
        totalRecords = dataResponse.totalRecords ?? "0";
        if (statusCode == 200 && dataResponse.success == 1) {
          if (dataResponse.technicianData?.isNotEmpty ?? false) {
            List<TechnicianData>? tempList = [];
            tempList = dataResponse.technicianData;
            listUser.addAll(tempList ?? []);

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
            listUser = [];
          }

          print("Display user data length : ${listUser.length}");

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
        print("Failed to fetch user data : $error");
      }
    } else {
      noInterNet(context);
    }
  }
  @override
  void castStatefulWidget() {
    widget is AllUserListScreen;
  }
}
