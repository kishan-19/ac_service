import 'dart:convert';
import 'dart:io';

import 'package:ac_service/model/CommonResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';


import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';

class StartJobScreen extends StatefulWidget {
final String jobId;
  const StartJobScreen({super.key,required this.jobId});

  @override
  BaseState<StartJobScreen> createState() => _StartJobScreenState();
}

class _StartJobScreenState extends BaseState<StartJobScreen> {
  bool _isLoading = false;

  TextEditingController dateTimeController = TextEditingController();
  TextEditingController remarkController = TextEditingController();


  List<String> _images = [];
  final ImagePicker _picker = ImagePicker();


  String selectedPaymentMethod = "";
  @override
  void initState() {
    setValue();
    super.initState();
  }

  setValue(){
    dateTimeController.text = getCommFormatedDate(DateTime.now());
  }

  //selected multiple images
  Future<void> _pickImage() async {
    try {
       List<XFile>? pickedFiles = await _picker.pickMultiImage();

      if (pickedFiles.isEmpty) return;

      setState(() {
        _images.addAll(
          pickedFiles.map((e) => e.path),
        );
      });
    } catch (e) {
      showToast("Failed to pick images", context);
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
        title: getTitle("Start Job".toUpperCase()),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                    vertical: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: dateTimeController,
                        keyboardType: TextInputType.datetime,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText:"Start Job Date",
                          hintStyle: getMediumTextStyle(color: textFiledColor),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Image.asset(
                              "assets/images/ic_date_calendar.png",
                              height: 10,
                              width: 10,
                            ),
                          ),
                        ),
                      ),
                      const Gap(16),
                      TextFormField(
                        cursorColor: black,
                        maxLines: 3,
                        controller: remarkController,
                        keyboardType: TextInputType.text,
                        onTapOutside: (value) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        decoration: InputDecoration(labelText: "Remark",alignLabelWithHint: true,),
                      ),
                      const Gap(16),
                      Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadiusGeometry.circular(kButtonCornerRadius),
                            border: Border.all(color: grayLightColor)
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Add Photos",
                                style: getSemiBoldTextStyle(),
                              ),
                            ),
                            const Gap(10),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                ..._images.map((file) {
                                  int index = _images.indexOf(file);
                                  return Stack(
                                    alignment: Alignment.topRight,
                                    children: [
                                      Container(
                                        height: 80,
                                        width: 80,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: Image.file(
                                            File(file),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          setState(() => _images.removeAt(index));
                                        },
                                        child: Image.asset("assets/images/ic_remove_circle.png",width: 22,height: 22,)
                                      ),
                                    ],
                                  );
                                }),
                                /// ADD IMAGE BUTTON
                                GestureDetector(
                                  onTap: () async {
                                    PermissionStatus statusStorage = await Permission.storage.request();
                                    PermissionStatus statusPhotos = await Permission.photos.request();
                                    if (statusPhotos.isGranted || statusStorage.isGranted) {
                                      _pickImage();
                                    } else {
                                      showToast("Permission Denied", context);
                                      openAppSettings();
                                    }
                                  },
                                  child: Container(
                                    height: 80,
                                    width: 80,
                                    padding: EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: textFieldBorder),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Image.asset("assets/images/ic_add_image.png",color: gray),
                                  ),
                                ),
                              ],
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
              padding: EdgeInsets.all(8),
              child: getCommonButton("Submit", _isLoading, () {
                if(dateTimeController.value.text.isEmpty){
                  showToast("Please select start job date", context);
                }else{
                 _callStartJobApi();
                }
              }),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void castStatefulWidget() {
    widget is StartJobScreen;
  }

  _callStartJobApi() async{
    if(isOnline)
    {

      try
      {
        setState(() {
          _isLoading = true;
        });


        Map<String, String> jsonBody;
        jsonBody = {
          "job_id": (widget as StartJobScreen).jobId,
          "start_date" : dateTimeController.text,
          "remark" : remarkController.text,
        };

        print("Display json body : \n$jsonBody");

        final url = Uri.parse(apiUrl + apiStartJob);
        http.MultipartRequest request = http.MultipartRequest('POST', url,);
        request.headers.addAll({"Authorization": getToken()});


        if (_images.isNotEmpty) {
          for (int i = 0; i < _images.length; i++) {
            String imageFile = _images[i];

            request.files.add(
              await http.MultipartFile.fromPath(
                "images[$i]",
                imageFile,
              ),
            );
          }
        }
        request.fields.addAll(jsonBody);

        print("display request files : ${request.files}");

        http.StreamedResponse response = await request.send();
        var responseBytes = await response.stream.toBytes();
        var responseString = utf8.decode(responseBytes);

        final statusCode = response.statusCode;
        Map<String, dynamic> data = jsonDecode(responseString);
        var dataResponse = CommonResponseModel.fromJson(data);
        print("statusCode code $statusCode");

        if(statusCode == 200 && dataResponse.success == 1)
        {
          showToast(dataResponse.message, context);
          {
            setState(() {
              _isLoading = false;
            });
          }
          Navigator.pop(context,"success");
        }
        else
        {
          if(dataResponse.message?.isNotEmpty ?? false)
          {
            showToast(dataResponse.message, context);
          }
        }
        setState(() {
          _isLoading = false;
        });
      }
      catch(e)
      {
        print("Failed to submit Job started : $e");
        if(mounted)
        {
          setState(() {
            _isLoading = false;
          });
        }
      }



    }
    else
    {
      noInterNet(context);
    }
  }
}
