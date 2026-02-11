import 'dart:convert';

import 'package:ac_service/constant/colors.dart';
import 'package:ac_service/model/CommonResponseModel.dart';
import 'package:ac_service/model/services/serviceScreenResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/widgets/common_widget.dart';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../model/CommonModel.dart';
import '../../model/jobs/JobListScreenResponseModel.dart';
import '../../utils/app_utils.dart';

class AddNewJobScreen extends StatefulWidget {
  final bool isEdit;
  final JobList getSet;
  const AddNewJobScreen({super.key, required this.isEdit,required this.getSet});

  @override
  BaseState<AddNewJobScreen> createState() => _AddNewJobScreenState();
}

class _AddNewJobScreenState extends BaseState<AddNewJobScreen> {
  bool isForEdit = false;
   JobList getSet = JobList();

  bool _isLoading = false;
  bool isServiceDataLoading = false;

  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController dateTimeController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  TextEditingController serviceTypeController = TextEditingController();
  TextEditingController jobTypeController = TextEditingController();
  TextEditingController contractPeriodController = TextEditingController();
  TextEditingController acTypeController = TextEditingController();


  List<ServiceData> listServiceData = [];
  List<String> listJobTypes = [];
  List<String> listContractJobPeriod = [];
  List<String> listAcType = [];
  List<VariationModel> variationItems = [];


  @override
  void initState() {
  isForEdit = (widget as AddNewJobScreen).isEdit;
  fetchServiceList();
  _setData();
    super.initState();
  }


  _setData(){
    // listAcType = ["Central Air Conditioner","Ductless Mini-Split","Window Air Conditioner","Portable Air Conditioner","Floor-Mounted Air Conditioner","Smart Air Conditioner","Geothermal Air Conditioning System","Hybrid / Dual Fuel Air Conditioner","Evaporator Cooler"];
    listAcType = ["Split AC","Floor/Ceiling Suspended","VRF Variable Refrigerant Flow","VRV X","Wall Mounted","Floor Standing","Ducted","Chiller"];
    jobTypeController.text = "Single";
    listJobTypes = ["Single","Contract"];
    listContractJobPeriod = ["3 Month","6 Month" , "1 Year"];

    if(isForEdit){
      getSet = (widget as AddNewJobScreen).getSet;
      nameController.text = getSet.name ?? "";
      numberController.text = getSet.contactNo ?? "";
      addressController.text = getSet.address ?? "";
      cityController.text = getSet.city ?? "";
      pinCodeController.text = getSet.pincode ?? "";
      acTypeController.text = getSet.acType ?? "";
      jobTypeController.text = getSet.jobType ?? "";
      contractPeriodController.text = getSet.contractPeriod ?? "";
      serviceTypeController.text = getSet.serviceType ?? "";
      dateTimeController.text = getSet.createdAt ?? "";
      priceController.text = getSet.amount ?? "";
      notesController.text = getSet.remarks ?? "";
      notesController.text = getSet.remarks ?? "";

      if (getSet.variations != null && getSet.variations!.isNotEmpty) {
        for (int i = 0; i < getSet.variations!.length; i++) {
          final variation = getSet.variations![i];

          variationItems.add(VariationModel(variation: variation.variation,location: variation.location,complains: variation.complains,),);
        }
      }else{
        variationItems.add(VariationModel(complains: "",location: "",variation: ""));
      }
    }else{
      variationItems.add(VariationModel(complains: "",location: "",variation: ""));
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
        title: (widget as AddNewJobScreen).isEdit == true
            ? getTitle("update Job".toUpperCase())
            : getTitle("Add New Job".toUpperCase()),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 8.0,
            right: 8.0,
            top: 10,
            bottom: 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                cursorColor: black,
                controller: nameController,
                keyboardType: TextInputType.name,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Full Name"),
              ),
              const Gap(14),
              TextField(
                cursorColor: black,
                controller: numberController,
                keyboardType: TextInputType.phone,
                maxLength: 13,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(
                  counterText: "",
                  labelText: "Mobile number",
                ),
              ),
              const Gap(14),
              TextField(
                cursorColor: black,
                maxLines: 2,
                controller: addressController,
                keyboardType: TextInputType.text,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Address",alignLabelWithHint: true,),
              ),
              const Gap(14),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: TextField(
                      cursorColor: black,
                      controller: cityController,
                      decoration: InputDecoration(
                        labelText: "City",
                      ),
                    ),
                  ),
                  const Gap(8),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      cursorColor: black,
                      controller: pinCodeController,
                      maxLength: 6,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: InputDecoration(
                        counterText: "",
                        labelText: "Pin Code",
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(14),
              TextFormField(
                cursorColor: black,
                controller: acTypeController,
                keyboardType: TextInputType.text,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                style: getMediumTextStyle(fontSize: 14, color: blackLight),
                decoration: InputDecoration(labelText: "Ac Type", suffixIcon: getDownArrow()),
                readOnly: true,
                onTap: () {
                  openDialog(2);
                },
              ),
              const Gap(14),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onTap: ()=>openSelectJobTypeDialog(),
                      readOnly: true,
                      controller: jobTypeController,
                      decoration: InputDecoration(
                        labelText: "Job Type",
                        suffixIcon: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Image.asset(
                            "assets/images/ic_down.png",
                            height: 10,
                            width: 10,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Visibility(visible: jobTypeController.text == "Contract",child: Gap(8)),
                  Visibility(
                    visible: jobTypeController.text == "Contract",
                    child: Expanded(
                      child: TextField(
                        onTap: ()=>openContractJobPeriodDialog(),
                        readOnly: true,
                        controller: contractPeriodController,
                        decoration: InputDecoration(
                          labelText: "Contract Period",
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: Image.asset(
                              "assets/images/ic_down.png",
                              height: 10,
                              width: 10,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(14),
              TextFormField(
                cursorColor: black,
                controller: serviceTypeController,
                keyboardType: TextInputType.text,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                style: getMediumTextStyle(fontSize: 14, color: blackLight),
                decoration: InputDecoration(labelText: "Service Type", suffixIcon: isServiceDataLoading ? circularProgress() : getDownArrow()),
                readOnly: true,
                onTap: () {
                  openDialog(1);
                },
              ),
              const Gap(14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.all(0),
                    itemCount: variationItems.length,
                    itemBuilder: (context, index) {
                      final item = variationItems[index];

                      return Container(
                        key: ValueKey(item.id),
                        padding: const EdgeInsets.only(left: 12,right: 12,top: 12),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: grayLightColor),
                        ),
                        child: Column(
                          children: [
                            TextFormField(
                              // controller: item.variation,
                              initialValue: item.variation,
                              decoration: const InputDecoration(labelText: "Machine/Capacity"),
                              onChanged: (value) {
                                item.variation = value;
                              },
                            ),
                            const Gap(14),
                            TextFormField(
                              // controller: item.locationController,
                              initialValue: item.location,
                              decoration: const InputDecoration(labelText: "Location"),
                              onChanged: (value) {
                                item.location = value;
                              },
                            ),
                            const Gap(14),
                            TextFormField(
                              // controller: item.complainsController,
                              initialValue: item.complains,
                              decoration: const InputDecoration(labelText: "Complaint"),
                              onChanged: (value) {
                                item.complains = value;
                              },
                            ),
                            const Gap(8),
                            if (variationItems.length > 1)
                              Align(
                                alignment: Alignment.centerRight,
                                child:
                                IconButton(
                                  icon:  Image.asset("assets/images/ic_remove_circle.png",height: 24,width: 24,),
                                  onPressed: () {
                                    setState(() {
                                      variationItems.removeAt(index);
                                    });
                                  },
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      child: getCommonButtonWithIcon(
                        "Add One More",
                        "assets/images/ic_add.png",
                        isLeftRightSideIcon: false,
                        bgColor: green.withValues(alpha: 0.9),
                        isSmallFont: true,
                        false,
                            () {
                          setState(() {
                            variationItems.add(VariationModel(variation: "", location: "", complains: ""));
                          });
                        },
                      ),
                    ),
                ],
              ),
              const Gap(14),
              TextField(
                controller: dateTimeController,
                onTap: () async {
                  await _pickDateTime();
                },
                keyboardType: TextInputType.datetime,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: "Select Date",
                  hintStyle: getMediumTextStyle(color: textFiledColor),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Image.asset(
                      "assets/images/ic_calendar.png",
                      height: 10,
                      width: 10,
                    ),
                  ),
                ),
              ),
              const Gap(14),
              TextField(
                cursorColor: black,
                controller: priceController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(
                  counterText: "",
                  labelText: "Price",
                ),
              ),
              const Gap(14),
              TextFormField(
                cursorColor: black,
                maxLines: 3,
                controller: notesController,
                keyboardType: TextInputType.text,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Notes", alignLabelWithHint: true,),
              ),
              Container(
                margin: EdgeInsets.only(top: 16),
                width: MediaQuery.of(context).size.width,
                child: getCommonButton("Submit", _isLoading, () {
                  if(nameController.text.isEmpty){
                    showToast("Please enter a full name", context);
                  }else if(numberController.text.isEmpty){
                    showToast("Please enter a mobile number", context);
                  }else if(numberController.text.length <= 7 || numberController.text.length >= 13){
                    showToast("Please enter a valid mobile number", context);
                  }else if(addressController.text.isEmpty){
                    showToast("Please enter a address", context);
                  }else if(cityController.text.isEmpty){
                    showToast("Please enter a city", context);
                  }else if(pinCodeController.text.isEmpty){
                    showToast("Please enter a pin code", context);
                  }else if(pinCodeController.text.length != 6){
                    showToast("Please enter a valid pin code", context);
                  }else if(acTypeController.text.isEmpty){
                    showToast("Please choose a ac type", context);
                  }else if(jobTypeController.text.isEmpty){
                    showToast("Please choose a job type", context);
                  }else if(jobTypeController.text == "Contract" && contractPeriodController.text.isEmpty){
                    showToast("Please choose a contract period", context);
                  }else if(serviceTypeController.text.isEmpty){
                    showToast("Please choose a service type", context);
                  }else if (!validateVariations(context)) {
                    return;
                  }else if(dateTimeController.text.isEmpty){
                    showToast("Please select a date & time", context);
                  }
                  else if(priceController.text.isEmpty){
                    showToast("Please enter a price", context);
                  }
                  else{
                    _saveJob();
                  }
                }),
              )
            ],
          ),
        ),
      ),
    );
  }

  bool validateVariations(BuildContext context) {
    if (variationItems.isEmpty) {
      showToast("Please add at least one machine detail", context);
      return false;
    }

    for (int i = 0; i < variationItems.length; i++) {
      final item = variationItems[i];

      if ((item.variation).trim().isEmpty) {
        showToast("Please enter machine / capacity (Item ${i + 1})", context);
        return false;
      }

      if ((item.location).trim().isEmpty) {
        showToast("Please enter location (Item ${i + 1})", context);
        return false;
      }

      if ((item.complains).trim().isEmpty) {
        showToast("Please enter complaint (Item ${i + 1})", context);
        return false;
      }
    }
    return true;
  }

  openSelectJobTypeDialog() {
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
                getBottomSheetHeaderWithoutButton(context, "Select Job Types"),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: listJobTypes.length,
                    physics: BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(0),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          setState(() {

                            if(listJobTypes[index] == "Contract"){
                            jobTypeController.text = listJobTypes[index];
                            Navigator.pop(context);
                            openContractJobPeriodDialog();
                            }else{
                              jobTypeController.text = listJobTypes[index];
                              Navigator.pop(context);
                            }
                          });
                        },
                        child: getBottomSheetItemWithoutSelection(
                          listJobTypes[index],
                          jobTypeController.text == listJobTypes[index],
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

  openContractJobPeriodDialog() {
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
                getBottomSheetHeaderWithoutButton(context, "Select Contract Period"),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: listContractJobPeriod.length,
                    physics: BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(0),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          setState(() {
                            contractPeriodController.text = listContractJobPeriod[index];
                            Navigator.pop(context);
                          });
                        },
                        child: getBottomSheetItemWithoutSelection(listContractJobPeriod[index],
                          contractPeriodController.text == listContractJobPeriod[index],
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

  Future<void> _pickDateTime() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 2),
    );

      if (pickedDate != null) {
        final DateTime finalDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
        );

        final formatted = DateFormat(
          "dd MMM yyyy",
        ).format(finalDateTime);
        setState(() {
          dateTimeController.text = formatted;
        });
      // }
    }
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

          if(serviceTypeController.text.isNotEmpty)
          {
            for(int i =0; i < listServiceData.length; i++)
            {
              if(serviceTypeController.text == listServiceData[i].name)
              {
                serviceTypeController.text = listServiceData[i].name ?? "";
              }
            }
            setState(() {});
          }
          else
          {
            serviceTypeController.text = listServiceData.first.name ?? "";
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

  String passVariationFormate(){
    String returnData = '';
    List<Map<String,String>> formateData = [];

    for(var i=0; i < variationItems.length; i++)
    {
      Map<String, String> getSet = {
        "variation": variationItems[i].variation,
        "location": variationItems[i].location,
        "complains": variationItems[i].complains,
      };

      print("Display variation Items data : $getSet");
      formateData.add(getSet);
    }
    returnData = jsonEncode(formateData);
    return returnData;
  }

  _saveJob() async {
    if (isOnline) {
      try {
        setState(() {
          _isLoading = true;
        });

        String passVariation = passVariationFormate();
        print( " <><><> variation : $passVariation");

        HttpWithMiddleware http = logger();
        Map<String, String> jsonBody;

        if (isForEdit) {
          jsonBody = {
            "name":nameController.text,
            "contact_no":numberController.text,
            "address":addressController.text,
            "city":cityController.text,
            "pincode":pinCodeController.text,
            "ac_type":acTypeController.text,
            "job_type":jobTypeController.text,
            "contract_period":contractPeriodController.text,
            "service_type":serviceTypeController.text,
            "date":dateTimeController.text,
            "price":priceController.text,
            "remarks":notesController.text,
            "job_id":getSet.jobId ?? "",
            "variation":passVariation,
          };
        } else {
          jsonBody = {
            "name":nameController.text,
            "contact_no":numberController.text,
            "address":addressController.text,
            "city":cityController.text,
            "pincode":pinCodeController.text,
            "ac_type":acTypeController.text,
            "job_type":jobTypeController.text,
            "contract_period":contractPeriodController.text,
            "service_type":serviceTypeController.text,
            "date":dateTimeController.text,
            "price":priceController.text,
            "remarks":notesController.text,
            "variation":passVariation,
          };
        }

        print("Display json body : \n$jsonBody");
        final url = Uri.parse(apiUrl + apiSaveJob,);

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
            print("Failed to add Job : ${dataResponse.message}");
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
                  getBottomSheetHeaderWithoutButton(context,  isFor== 1 ? "Select Service Type" : "Select Ac Type"),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: isFor == 1 ? listServiceData.length : listAcType.length,
                      physics: BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(0),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {

                            if(isFor == 1)
                            {
                              setState(() {
                                serviceTypeController.text = listServiceData[index].name ?? "";
                              });
                            }
                            else
                            {
                              setState(() {
                                acTypeController.text = listAcType[index];
                              });
                            }
                            Navigator.pop(context);
                          },
                          child: isFor == 1 ?
                          getBottomSheetItemWithoutSelection(listServiceData[index].name ?? "", serviceTypeController.text == "${listServiceData[index].name}", false) :
                          getBottomSheetItemWithoutSelection(listAcType[index], acTypeController.text == listAcType[index], false),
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

  @override
  void castStatefulWidget() {
    widget is AddNewJobScreen;
  }
}
