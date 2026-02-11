import 'dart:convert';

import 'package:ac_service/network/base_class.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonResponseModel.dart';
import '../../model/services/serviceScreenResponseModel.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';

class AddServiceScreen extends StatefulWidget {
  final bool isEdit;
  final ServiceData getSet;
  const AddServiceScreen({super.key, required this.isEdit,required this.getSet});

  @override
  BaseState<AddServiceScreen> createState() => _AddServiceScreenState();
}

class _AddServiceScreenState extends BaseState<AddServiceScreen> {
  ServiceData getSet = ServiceData();
  bool isForEdit = false;
  bool _isLoading = false;

  final TextEditingController _serviceNameController = TextEditingController();

  @override
  void initState() {
    isForEdit = (widget as AddServiceScreen).isEdit;
    _setData();
    super.initState();
  }

  _setData(){
    if(isForEdit){
      getSet = (widget as AddServiceScreen).getSet;
     _serviceNameController.text = getSet.name ?? "";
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
        title: (widget as AddServiceScreen).isEdit == true
            ? getTitle(" Update Service".toUpperCase())
            : getTitle("Add New Service".toUpperCase()),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 10,
          ),
          child: Column(
            children: [
              Gap(MediaQuery.of(context).size.height * 0.2),
              TextFormField(
                cursorColor: black,
                controller: _serviceNameController,
                keyboardType: TextInputType.name,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Service Name"),
              ),
              Gap(26),
              SizedBox(
                width:MediaQuery.of(context).size.width,
                child: getCommonButton("Submit", _isLoading, () =>_saveService()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _saveService() async {
    if (isOnline) {
      try {
        setState(() {
          _isLoading = true;
        });

        HttpWithMiddleware http = logger();
        Map<String, String> jsonBody;

        if (isForEdit) {
          jsonBody = {
            "name":_serviceNameController.text,
            "is_active":"1",
            "service_id":getSet.serviceId ?? ""
          };
        } else {
          jsonBody = {
            "name":_serviceNameController.text,
            "is_active":"1",
          };
        }

        print("Display json body : \n$jsonBody");
        final url = Uri.parse(apiUrl + apiSaveService,);

        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);

        final statusCode = response.statusCode;
        Map<String, dynamic> data = jsonDecode(response.body);
        var dataResponse = CommonResponseModel.fromJson(data);

        if (statusCode == 200 && dataResponse.success == 1) {
          showToast(dataResponse.message, context);
          if (mounted) {
            setState(() {
              _isLoading = false;
            });
          }
          Navigator.pop(context, "success");
        } else {
          if (dataResponse.message?.isNotEmpty ?? false) {
            showToast(dataResponse.message, context);
            print("Failed to add service : ${dataResponse.message}");
          }
        }
        setState(() {
          _isLoading = false;
        });
      } catch (e) {
        print("Failed to add job : $e");
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    } else {
      noInterNet(context);
    }
  }

  @override
  void castStatefulWidget() {
    widget is AddServiceScreen;
  }
}
