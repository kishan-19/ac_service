import 'dart:convert';

import 'package:ac_service/model/CommonResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonModel.dart';
import '../../model/lead/LeadDetailResponseModel.dart';
import '../../widgets/common_widget.dart';

class AddFollowUpScreen extends StatefulWidget {
  final LeadDetailData getSet;
  const AddFollowUpScreen(this.getSet, {super.key});

  @override
  BaseState<AddFollowUpScreen> createState() => _AddFollowUpScreenState();
}

class _AddFollowUpScreenState extends BaseState<AddFollowUpScreen> {

  bool isLoading = false;
  bool isLostRemark = false;

  TextEditingController remarkController = TextEditingController();
  TextEditingController lostRemarkController = TextEditingController();
  TextEditingController nextFollowUpDateController = TextEditingController();
  TextEditingController nextFollowUpTimeController = TextEditingController();

  String selectedStage = "New";
  String selectedStageId = "1";

  List<CommonValueModel> listLeadStatus = [];
  LeadDetailData getSet = LeadDetailData();

  @override
  void initState() {
    getSet = (widget as AddFollowUpScreen).getSet;
    setData();
    super.initState();
  }

  setData(){

    listLeadStatus = [
      CommonValueModel(displayValue: "New", passValue: "1", dayId: ""),
      CommonValueModel(displayValue: "Called", passValue: "2", dayId: ""),
      CommonValueModel(displayValue: "Converted", passValue: "3", dayId: ""),
      CommonValueModel(displayValue: "Lost", passValue: "4", dayId: ""),
    ];

    var now = DateTime.now();
    var formatter = DateFormat('dd MMM, yyyy');
    String formattedDate = formatter.format(now);
    if (formattedDate.isNotEmpty)
    {
      setState(() {
        nextFollowUpDateController.text = formattedDate;
      });
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        title: getTitle("Add Followup"),
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 0,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.pop(context);
          },
          child: getBackArrow(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Visibility(
                        visible: selectedStage != "Lost",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Followup Date",
                              style: getSemiBoldTextStyle(fontSize: 14),
                            ),
                            const Gap(8),
                            TextFormField(
                              cursorColor: black,
                              controller: nextFollowUpDateController,
                              keyboardType: TextInputType.datetime,
                              textInputAction: TextInputAction.done,
                              onTapOutside: (value) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              style: getMediumTextStyle(fontSize: 14, color: blackLight),
                              decoration: InputDecoration(hintText: "Select Followup Date"),
                              readOnly: true,
                              onTap: () {
                                showDatePickerNew();
                              },
                            ),

                            const Gap(16),

                            Text(
                              "Followup Time",
                              style: getSemiBoldTextStyle(fontSize: 14),
                            ),
                            const Gap(8),
                            TextFormField(
                              cursorColor: black,
                              controller: nextFollowUpTimeController,
                              keyboardType: TextInputType.datetime,
                              textInputAction: TextInputAction.done,
                              onTapOutside: (value) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              style: getMediumTextStyle(fontSize: 14, color: blackLight),
                              decoration: InputDecoration(hintText: "Select Followup Time"),
                              readOnly: true,
                              onTap: () {
                                showTimePickerNew();
                              },
                            ),
                            const Gap(16),
                          ],
                        ),
                      ),

                      Text(
                        "Stage",
                        style: getSemiBoldTextStyle(fontSize: 14),
                      ),
                      const Gap(8),
                      Wrap(
                        runSpacing: 6,
                        spacing: 6,
                        children: listLeadStatus.map((e) {
                          return buildStageChip(e, );
                        },
                        ).toList(),
                      ),
                      const Gap(16),
        
                      Visibility(
                        visible: !isLostRemark,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Remark",
                              style: getSemiBoldTextStyle(fontSize: 14),
                            ),
                            const Gap(8),
                            TextFormField(
                              cursorColor: black,
                              controller: remarkController,
                              keyboardType: TextInputType.multiline,
                              textInputAction: TextInputAction.newline,
                              onTapOutside: (value) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              style: getMediumTextStyle(fontSize: 14, color: blackLight),
                              decoration: InputDecoration(labelText: "Enter Remark", counterText: "", alignLabelWithHint: true),
                              maxLines: 3,
                            ),
                          ],
                        ),
                      ),
        
                      Visibility(
                        visible: isLostRemark,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Lost Reason",
                              style: getSemiBoldTextStyle(fontSize: 14),
                            ),
                            const Gap(8),
                            TextFormField(
                              cursorColor: black,
                              controller: lostRemarkController,
                              keyboardType: TextInputType.multiline,
                              textInputAction: TextInputAction.newline,
                              onTapOutside: (value) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              style: getMediumTextStyle(fontSize: 14, color: blackLight),
                              decoration: InputDecoration(labelText: "Enter Lost Reason", counterText: "", alignLabelWithHint: true),
                              maxLines: 3,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 4),
              child: getCommonButton(
                "Submit",
                isLoading,
                () {
                  hideKeyboard(context);
                  if(selectedStage != "Lost" && remarkController.text.isEmpty)
                  {
                    showToast("Please enter remark", context);
                  }
                  else if(selectedStage == "Lost" && lostRemarkController.text.isEmpty)
                  {
                    showToast("Please enter lost reason", context);
                  }
                  else if(selectedStage != "Lost" && nextFollowUpDateController.text.isEmpty)
                  {
                    showToast("Please enter next followup date", context);
                  }
                  else if(selectedStage != "Lost" && nextFollowUpTimeController.text.isEmpty)
                  {
                    showToast("Please enter next followup time", context);
                  }
                  else
                  {
                    if(isOnline)
                    {
                      addNextFollowUp();
                    }
                    else
                    {
                      noInterNet(context);
                    }
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildStageChip(CommonValueModel getSet) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() {
          selectedStage = getSet.displayValue;
          selectedStageId = getSet.passValue;

          if(selectedStage == "Lost")
          {
            isLostRemark = true;
          }
          else
          {
            isLostRemark = false;
          }

        });
      },
      child: Container(
        decoration: BoxDecoration(
            color: selectedStage == getSet.displayValue ? brandColor.withValues(alpha: 0.1) : white,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: selectedStage == getSet.displayValue ? brandColor : gray)
        ),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        margin: const EdgeInsets.only(top: 6),
        child: Text(
          getSet.displayValue,
          style: getRegularTextStyle(fontSize: 14, color:  selectedStage == getSet.displayValue ? brandColor : black),
        ),
      ),
    );
  }

  Future<void> showDatePickerNew() async {
    DateTime? result = await showDatePicker(
        context: context,
        firstDate: DateTime.now(),
        lastDate: DateTime(DateTime.now().year + 5, 12, 31),
        currentDate: DateTime.now(),
        builder: (context, Widget? child) => Theme(
          data: Theme.of(context).copyWith(appBarTheme: Theme.of(context).appBarTheme.copyWith(backgroundColor: black, iconTheme: Theme.of(context).appBarTheme.iconTheme?.copyWith(color: white)),
              scaffoldBackgroundColor: white,
              colorScheme: const ColorScheme.light(onPrimary: white, primary: black)),
          child: child!,
        ),
        initialDate: DateTime.now());

    if (result != null)
    {
      String startDateFormat = DateFormat('dd MMM, yyyy').format(result);
      setState(() {
        if (startDateFormat.isNotEmpty)
        {
          nextFollowUpDateController.text = startDateFormat;
        }
      });
    }
  }

  Future<String> showTimePickerNew() async {
    var time = "";

    TimeOfDay currentTime = TimeOfDay.now();

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: currentTime.hour,minute: 0),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: black,
              onSurface: black,
            ),
            timePickerTheme: TimePickerThemeData(
              dayPeriodColor: black,
              dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
                return states.contains(WidgetState.selected) ? white : black;
              },
              ),
            ),
            buttonTheme: const ButtonThemeData(
              colorScheme: ColorScheme.light(
                primary: black,
              ),
            ),
          ),
          child: MediaQuery(
            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
            child: child ?? Container(),
          ),
        );
      },
    );

    if (picked != null)
    {
      DateTime tempDate = DateFormat("hh:mm").parse("${picked.hour}:${picked.minute}");
      var dateFormat = DateFormat("hh:mm a");
      time = dateFormat.format(tempDate);
      nextFollowUpTimeController.text = time;
    }

    print("selectedTimeType ==== ${nextFollowUpTimeController.text}");

    return time;
  }

  addNextFollowUp() async{
    if(isOnline)
    {
      setState(() {
        isLoading = true;
      });

      HttpWithMiddleware http = logger();
      final url = Uri.parse(apiAddFollowUp);

      Map<String, String> jsonBody = {
        "id": getSet.id ?? "",
        "status_id": getSet.status ?? "",
        "lead_stage": selectedStage,
        "followup_comments": selectedStage == "Lost" ? lostRemarkController.text : remarkController.text,
        "next_followup_date": selectedStage == "Lost" ? "" : universalDateConverter("dd MMM, yyyy", "dd-MM-yyyy", nextFollowUpDateController.text),
        "next_followup_time": selectedStage == "Lost" ? "" : nextFollowUpTimeController.text ,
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
    else
    {
      noInterNet(context);
    }
  }

  @override
  void castStatefulWidget() {
    widget as AddFollowUpScreen;
  }
}
