import 'dart:convert';

import 'package:ac_service/model/CommonResponseModel.dart';
import 'package:ac_service/model/lead/LeadListResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonModel.dart';
import '../../model/services/serviceScreenResponseModel.dart';
import '../../widgets/common_widget.dart';

class AddLeadScreen extends StatefulWidget {
  final LeadListData getSet;
  final bool isFromEdit;
  const AddLeadScreen(this.getSet, this.isFromEdit, {super.key});

  @override
  BaseState<AddLeadScreen> createState() => _AddLeadScreenState();
}

class _AddLeadScreenState extends BaseState<AddLeadScreen> {

  bool isLoading = false;
  bool isFromEdit = false;
  bool isServiceDataLoading = false;

  TextEditingController nameController = TextEditingController();
  TextEditingController contactNoController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController zipcodeController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController priorityController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  TextEditingController assignedToController = TextEditingController();

  String selectedLeadType = "";
  String selectedLeadPriority = "";

  LeadListData getSet = LeadListData();
  // List<CommonValueModel> listLeadType = [];
  List<CommonValueModel> listLeadOPriority = [];
  List<ServiceData> listServiceData = [];

  @override
  void initState() {
    getSet = (widget as AddLeadScreen).getSet;
    isFromEdit = (widget as AddLeadScreen).isFromEdit;
    fetchServiceList();
    setData();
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

    listLeadOPriority = [
      CommonValueModel(displayValue: "Hot", passValue: "Hot", dayId: ""),
      CommonValueModel(displayValue: "Cold", passValue: "Cold", dayId: ""),
      CommonValueModel(displayValue: "Warm", passValue: "Warm", dayId: ""),
    ];

    if(isFromEdit)
    {
      nameController.text = getSet.name ?? "";
      contactNoController.text = getSet.contactNo ?? "";
      emailController.text = getSet.email ?? "";
      addressController.text = getSet.address ?? "";
      cityController.text = getSet.city ?? "";
      stateController.text = getSet.state ?? "";
      zipcodeController.text = getSet.zipcode ?? "";
      remarksController.text = getSet.remarks ?? "";
      assignedToController.text = getSet.assignedTo ?? "";

      selectedLeadType = getSet.type ?? "";

      // for(int i =0; i< listLeadType.length; i++)
      // {
      //   if(selectedLeadType.toLowerCase() == listLeadType[i].passValue)
      //   {
      //     selectedLeadType = listLeadType[i].passValue;
      //     typeController.text = listLeadType[i].displayValue;
      //   }
      // }

      for(int i =0; i< listLeadOPriority.length; i++)
      {
        if(getSet.priority == listLeadOPriority[i].passValue)
        {
          selectedLeadPriority = listLeadOPriority[i].passValue;
          priorityController.text = listLeadOPriority[i].displayValue;
        }
      }

      setState(() {});

    }
    else
    {
      selectedLeadPriority = listLeadOPriority.first.passValue;
      priorityController.text = listLeadOPriority.first.displayValue;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
          child: getBackArrow(),
        ),
        titleSpacing: 0,
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        title: getTitle(isFromEdit ? "Update Lead" : "Add Lead"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  cursorColor: black,
                  controller: nameController,
                  keyboardType: TextInputType.text,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "Name"),
                ),
                const Gap(16),
                TextFormField(
                  cursorColor: black,
                  controller: contactNoController,
                  keyboardType: TextInputType.number,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "Contact no", counterText: ""),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  maxLength: 10,
                ),
                const Gap(16),
                TextFormField(
                  cursorColor: black,
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "Email"),
                ),
                const Gap(16),
                TextFormField(
                  cursorColor: black,
                  controller: addressController,
                  keyboardType: TextInputType.streetAddress,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "Address"),
                ),
                const Gap(16),TextFormField(
                  cursorColor: black,
                  controller: cityController,
                  keyboardType: TextInputType.text,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "City"),
                ),
                const Gap(16),
                TextFormField(
                  cursorColor: black,
                  controller: stateController,
                  keyboardType: TextInputType.text,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "State"),
                ),
                const Gap(16),
                TextFormField(
                  cursorColor: black,
                  controller: zipcodeController,
                  keyboardType: TextInputType.number,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "Zipcode"),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
                const Gap(16),
                TextFormField(
                  cursorColor: black,
                  controller: typeController,
                  keyboardType: TextInputType.text,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "Select Type", suffixIcon: isServiceDataLoading ? circularProgress() : getDownArrow()),
                  readOnly: true,
                  onTap: () {
                    openDialog(1);
                  },
                ),
                const Gap(16),
                TextFormField(
                  cursorColor: black,
                  controller: priorityController,
                  keyboardType: TextInputType.text,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "Select Priority", suffixIcon: getDownArrow()),
                  readOnly: true,
                  onTap: () {
                    openDialog(2);
                  },
                ),
                const Gap(16),
                TextFormField(
                  cursorColor: black,
                  controller: remarksController,
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  style: getMediumTextStyle(fontSize: 14, color: blackLight),
                  decoration: InputDecoration(labelText: "Remarks", alignLabelWithHint: true),
                  maxLines: 5,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.only(top: 30, bottom: 10),
                  child: getCommonButton(
                    "Submit",
                    isLoading,
                    () {
                      if(nameController.text.isEmpty)
                      {
                        showToast("Please enter name", context);
                      }
                      else if(contactNoController.text.isEmpty)
                      {
                        showToast("Please enter contact no", context);
                      }
                      else if(emailController.text.isEmpty)
                      {
                        showToast("Please enter email", context);
                      }
                      else if(addressController.text.isEmpty)
                      {
                        showToast("Please enter address", context);
                      }
                      else if(cityController.text.isEmpty)
                      {
                        showToast("Please enter city name", context);
                      }
                      else if(stateController.text.isEmpty)
                      {
                        showToast("Please enter state name", context);
                      }
                      else if(zipcodeController.text.isEmpty)
                      {
                        showToast("Please enter zipcode", context);
                      }
                      else if(typeController.text.isEmpty)
                      {
                        showToast("Please select lead type", context);
                      }
                      else if(priorityController.text.isEmpty)
                      {
                        showToast("Please select lead priority", context);
                      }
                      else if(remarksController.text.isEmpty)
                      {
                        showToast("Please enter remarks", context);
                      }
                      else
                      {
                        if(isOnline)
                        {
                          _addUpdateLead();
                        }
                        else
                        {
                          noInterNet(context);
                        }
                      }
                    }
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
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
                  getBottomSheetHeaderWithoutButton(context, isFor == 1 ? "Select Type" : "Select Priority"),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: isFor == 1 ? listServiceData.length : listLeadOPriority.length,
                      physics: BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(0),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
          
                            if(isFor == 1)
                            {
                              setState(() {
                                typeController.text = listServiceData[index].name ?? "";
                                selectedLeadType = listServiceData[index].name ?? "";
                              });
                            }
                            else
                            {
                              setState(() {
                                priorityController.text = listLeadOPriority[index].displayValue;
                                selectedLeadPriority = listLeadOPriority[index].passValue;
                              });
                            }
                            Navigator.pop(context);
                          },
                          child: isFor == 1 ?
                          getBottomSheetItemWithoutSelection(listServiceData[index].name ?? "", selectedLeadType == "${listServiceData[index].name}", false) :
                          getBottomSheetItemWithoutSelection(listLeadOPriority[index].displayValue, selectedLeadPriority == listLeadOPriority[index].passValue, false),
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

          if(selectedLeadType.isNotEmpty)
          {
            for(int i =0; i < listServiceData.length; i++)
            {
              if(selectedLeadType == listServiceData[i].name)
              {
                selectedLeadType = listServiceData[i].name ?? "";
                typeController.text = listServiceData[i].name ?? "";
              }
            }
            setState(() {});
          }
          else
          {
            selectedLeadType = listServiceData.first.name ?? "";
            typeController.text = listServiceData.first.name ?? "";
            setState(() {});
          }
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

  _addUpdateLead() async{
    if(isOnline)
    {
      try
      {
        setState(() {
          isLoading = true;
        });

        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiAddLead);

        Map<String, String> jsonBody = {
          "id": isFromEdit ? getSet.id ?? "" : "",
          "name": nameController.text,
          "contact_no": contactNoController.text,
          "email": emailController.text,
          "address": addressController.text,
          "city": cityController.text,
          "state": stateController.text,
          "zipcode": zipcodeController.text,
          "type": selectedLeadType,
          "priority": selectedLeadPriority,
          "status": isFromEdit ? getSet.status ?? "" : "1",
          "remarks": remarksController.text,
          "assigned_to": "",
        };

        final response = await http.post(url, body: jsonBody, headers: {"Authorization": getToken()});
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = CommonResponseModel.fromJson(user);

        if(statusCode == 200 && dataResponse.success == 1)
        {
          showToast(dataResponse.message, context);
          Navigator.pop(context, "success");
        }
        else
        {
          showToast(dataResponse.message, context);
        }

        setState(() {
          isLoading = false;
        });
      }
      catch(e)
      {
        print("Failed to add lead : $e");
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
    widget as AddLeadScreen;
  }
}
