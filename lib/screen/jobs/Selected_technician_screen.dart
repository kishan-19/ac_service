

import 'dart:convert';

import 'package:ac_service/model/technician/TechnicianScreenResponseModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../network/base_class.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/loading.dart';
import '../../widgets/no_data.dart';

class SelectTechnicianScreen extends StatefulWidget {
  const SelectTechnicianScreen({super.key});

  @override
  BaseState<SelectTechnicianScreen> createState() => _SelectTechnicianScreenState();
}

class _SelectTechnicianScreenState extends BaseState<SelectTechnicianScreen> {

  bool isLoading = false;

  TextEditingController searchController = TextEditingController();
  List<TechnicianData> listTechnicianData = [];
  String searchValue = "";

  ScrollController _scrollViewController = ScrollController();
  bool _isLoadingMore = false;
  int _pageIndex = 0;
  final int _pageResult = 50;
  bool _isLastPage = false;
  bool isScrollingDown = false;

  String totalRecords = "0";

  @override
  void initState() {
    fetchTechnicianList(true);
    _scrollViewController = ScrollController();
    _scrollViewController.addListener(() {
      if (_scrollViewController.position.userScrollDirection == ScrollDirection.reverse)
      {
        if (!isScrollingDown)
        {
          isScrollingDown = true;
          setState(() {});
        }
      }
      if (_scrollViewController.position.userScrollDirection == ScrollDirection.forward)
      {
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

  void pagination() {
    if (!_isLastPage && !_isLoadingMore)
    {
      if ((_scrollViewController.position.pixels == _scrollViewController.position.maxScrollExtent))
      {
        setState(() {
          _isLoadingMore = true;
          fetchTechnicianList(false);
        });
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        toolbarHeight: 55,
        automaticallyImplyLeading: false,
        title: getTitle(totalRecords == "0" ? "Select Technician" : "Select Technician ($totalRecords)"),
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.pop(context);
          },
          child: getCloseArrow(),
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: white,
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: searchController,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                  labelText: "Search type of Technician name...",
                  suffixIcon: Visibility(
                    visible: searchController.text.isNotEmpty,
                    replacement: const Icon(Icons.search),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        setState(() {
                          searchController.clear();
                        });
                        fetchTechnicianList(true, searchName: "");
                      },
                      child: Image.asset(
                        'assets/images/ic_close.png',
                        width: 16,
                        height: 16,
                        color: black,
                      ),
                    ),
                  ),
                  suffixIconConstraints: const BoxConstraints(
                      minWidth: 38,maxWidth: 38,minHeight: 20,maxHeight: 20
                  )
              ),
              onSubmitted: (value) {
                fetchTechnicianList(true, searchName: value);
              },
              onChanged: (value) {
                if(value.isEmpty)
                {
                  fetchTechnicianList(true, searchName: "");
                }
                setState(() { });
              },
            ),
            const Gap(16),
            Expanded(
              child: isLoading ?
              const Center(
                child: LoadingWidget(),
              ) : listTechnicianData.isEmpty ?
              const Center(
                child: NoDataWidget(message: "No Type OF Technician Found", image: "assets/images/ic_user_icon.png",),
              )
                  : ListView.builder(
                  itemCount: listTechnicianData.length,
                  shrinkWrap: true,
                  controller: _scrollViewController,
                  itemBuilder: (context, index) {

                    var data = listTechnicianData[index];

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        setState(() {
                          Navigator.pop(context, data);
                        });
                      },
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.only(left: 14.0,right: 14,top: 8,bottom: 8),
                            alignment: Alignment.centerLeft,
                            child: Text(
                                data.name ?? "",
                                style: getRegularTextStyle(fontSize: 14, color: black)
                            ),
                          ),
                          const Divider(thickness: 0.5,color: grayLightColor,endIndent: 4,indent: 4,)
                        ],
                      ),
                    );
                  }
              ),
            ),
            Visibility(
                visible: _isLoadingMore,
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 30, height: 30,
                          child: Lottie.asset('assets/images/loader.json', repeat: true, animate: true, frameRate: FrameRate.max)),
                      const Text(' Loading more...',
                          style: TextStyle(color: black, fontWeight: FontWeight.w400, fontSize: 16)
                      )
                    ],
                  ),
                )
            )
          ],
        ),
      ),
    );
  }

  fetchTechnicianList(bool isFirstTime, {String searchName = ""}) async{
    if(isOnline)
    {
      if(isFirstTime)
      {
        setState(() {
          isLoading = true;
          listTechnicianData = [];
          _isLoadingMore = false;
          _pageIndex = 0;
          _isLastPage = false;
        });
      }

      HttpWithMiddleware http = logger();

      Map<String, String> jsonBody = {
        "page": _pageIndex.toString(),
        "limit": _pageResult.toString(),
        "search": searchName
      };

      final url = Uri.parse(apiUrl + apiTechnicianList);

      final response = await http.post(url,body: jsonBody, headers: {
        "Authorization": getToken(),
      });

      final statusCode = response.statusCode;
      final body = response.body;
      Map<String, dynamic> data = jsonDecode(body);
      var dataResponse = TechnicianScreenResponseModel.fromJson(data);

      if(statusCode == 200 && dataResponse.success == 1)
      {
        setState(() {
          totalRecords = "${dataResponse.totalRecords}";
        });
        if(dataResponse.technicianData?.isNotEmpty ?? false || dataResponse.technicianData != null)
        {

          List<TechnicianData>? _tempList = [];
          _tempList = dataResponse.technicianData ?? [];
          listTechnicianData.addAll(_tempList);

          if (_tempList.isNotEmpty)
          {
            _pageIndex += 1;
            if (_tempList.isEmpty || _tempList.length % _pageResult != 0)
            {
              _isLastPage = true;
            }
          }
        }
        else
        {
          listTechnicianData = [];
        }
        print("display technician type list length : ${listTechnicianData.length}");
      }
      else
      {
        listTechnicianData = [];
      }

      setState(() {
        isLoading = false;
        _isLoadingMore = false;
      });

    }
    else
    {
      noInterNet(context);
      setState(() {
        isLoading = false;
        _isLoadingMore = false;
      });
    }
  }

  @override
  void castStatefulWidget() {
    widget as SelectTechnicianScreen;
  }
}
