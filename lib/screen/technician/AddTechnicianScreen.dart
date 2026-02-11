import 'dart:convert';
import 'dart:io';

import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonResponseModel.dart';
import '../../model/services/serviceScreenResponseModel.dart';
import '../../model/technician/TechnicianScreenResponseModel.dart';
import '../../widgets/common_widget.dart';

class AddTechnicianScreen extends StatefulWidget {
  final bool isEdit;
  final TechnicianData getSet;
  const AddTechnicianScreen({super.key, required this.isEdit , required this.getSet});

  @override
  BaseState<AddTechnicianScreen> createState() => _AddTechnicianScreenState();
}

class _AddTechnicianScreenState extends BaseState<AddTechnicianScreen> {
  bool _isLoading = false;
  bool isForEdit = false;
  bool isServiceDataLoading = false;

   TechnicianData getSet = TechnicianData();
  List<ServiceData> listServiceData = [];


  TextEditingController nameController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController areaController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController serviceOfferedController = TextEditingController();
  TextEditingController experienceController = TextEditingController();

  String _selectedImage = "";
  String _coverImage = "";
  final ImagePicker _picker = ImagePicker();
  @override
  void initState() {
    isForEdit = (widget as AddTechnicianScreen).isEdit;
    _setData();
    fetchServiceList();
    super.initState();
  }

  _setData(){
    if(isForEdit){
      getSet = (widget as AddTechnicianScreen).getSet;
      nameController.text = getSet.name ?? "";
      numberController.text = getSet.contactNo ?? "";
      companyNameController.text = getSet.companyName ?? "";
      emailController.text = getSet.email ?? "";
      areaController.text = getSet.area ?? "";
      cityController.text = getSet.city ?? "";
      pinCodeController.text = getSet.pincode ?? "";
      stateController.text = getSet.state ?? "";
      serviceOfferedController.text = getSet.service ?? "";
      experienceController.text = getSet.experience ?? "";
      _coverImage = getSet.profilePicture ?? "";

    }
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = image.path; // replace previous image
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
          child: getBackArrow(),
        ),
        titleSpacing: 0,
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        title: (widget as AddTechnicianScreen).isEdit == true
            ? getTitle("update Technician".toUpperCase())
            : getTitle("Add Technician".toUpperCase()),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 10,
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    _coverImage.isNotEmpty || _coverImage != "" ?
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Container(
                          height: 82,
                          width: 82,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: textFieldBorder,
                            ),
                            shape: BoxShape.circle
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child:  CachedNetworkImage(
                              imageUrl: _coverImage,
                              // height: 160,
                              // width: 140,
                              fit: BoxFit.cover,
                              placeholder: (context, url) =>
                                  Image.asset(
                                    "assets/images/ic_placeholder_image.png",
                                    height: 160,
                                    width: 140,
                                    fit: BoxFit.cover,
                                  ),
                              errorWidget: (context, url, error) {
                                return Image.asset(
                                  "assets/images/ic_placeholder_image.png",
                                  height: 160,
                                  width: 140,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _coverImage = "";
                            });
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.black54,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ) :
                    _selectedImage != ""
                        || _selectedImage.isNotEmpty
                        ? Stack(
                            alignment: Alignment.topRight,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(42),
                                child: Image.file(
                                  File(_selectedImage),
                                  height: 82,
                                  width: 82,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedImage = "";
                                  });
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.black54,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : GestureDetector(
                            onTap: () async {
                              PermissionStatus status = await Permission
                                  .storage
                                  .request();
                              if (status.isGranted) {
                                _pickImage();
                              } else {
                                showToast("Permission Denied", context);
                                openAppSettings();
                              }
                            },
                            child: Container(
                              height: 80,
                              width: 80,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: textFieldBorder,
                                ),
                                borderRadius: BorderRadius.circular(42),
                              ),
                              child: const Icon(
                                Icons.add_a_photo_outlined,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                    const Gap(8),
                    Text(
                      "Add Profile Photo",
                      style: getSemiBoldTextStyle(),
                    ),
                  ],
                ),
              ),
              const Gap(12),
              TextFormField(
                cursorColor: black,
                controller: nameController,
                keyboardType: TextInputType.name,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Full Name"),
              ),
              const Gap(12),
              TextFormField(
                cursorColor: black,
                controller: companyNameController,
                keyboardType: TextInputType.name,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Company Name"),
              ),
              const Gap(12),
              TextFormField(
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
              const Gap(12),
              TextFormField(
                cursorColor: black,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(
                  counterText: "",
                  labelText: "Email address",
                ),
              ),
              const Gap(12),
              TextFormField(
                cursorColor: black,
                controller: areaController,
                keyboardType: TextInputType.text,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Area"),
              ),
              const Gap(12),
              TextFormField(
                cursorColor: black,
                controller: cityController,
                keyboardType: TextInputType.text,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(
                  labelText: "City",
                  hintStyle: getMediumTextStyle(
                    color: textFiledColor,
                  ),
                ),
              ),
              const Gap(12),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: TextFormField(
                      cursorColor: black,
                      controller: stateController,
                      keyboardType: TextInputType.text,
                      onTapOutside: (value) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      decoration: InputDecoration(
                        labelText: "State",
                        hintStyle: getMediumTextStyle(
                          color: textFiledColor,
                        ),
                      ),
                    ),
                  ),
                  const Gap(12),
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      cursorColor: black,
                      controller: pinCodeController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      onTapOutside: (value) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      decoration: InputDecoration(
                        counterText: "",
                        labelText: "Pin code",
                        hintStyle: getMediumTextStyle(
                          color: textFiledColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(12),
              TextFormField(
                cursorColor: black,
                controller: serviceOfferedController,
                keyboardType: TextInputType.text,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                style: getMediumTextStyle(fontSize: 14, color: blackLight),
                decoration: InputDecoration(labelText: "Service Offered name", suffixIcon: isServiceDataLoading ? circularProgress() : getDownArrow()),
                readOnly: true,
                onTap: () {
                  openDialog();
                },
              ),
              const Gap(12),
              TextFormField(
                cursorColor: black,
                controller: experienceController,
                keyboardType: TextInputType.text,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Experience"),
              ),
              const Gap(16),
              SizedBox(
                width: mediaQuerySize.width,
                child: getCommonButton("Submit", _isLoading, () {
                  if(nameController.text.isEmpty){
                    showToast("Please enter a full name", context);
                  }else if(companyNameController.text.isEmpty){
                    showToast("Please enter a company name", context);
                  }else if(numberController.text.isEmpty){
                    showToast("Please enter a mobile number", context);
                  }else if(numberController.text.length <= 7 || numberController.text.length >= 13){
                    showToast("Please enter a valid mobile number", context);
                  }else if(areaController.text.isEmpty){
                    showToast("Please enter a area", context);
                  }else if(cityController.text.isEmpty){
                    showToast("Please enter a city", context);
                  }else if(stateController.text.isEmpty){
                    showToast("Please enter a state", context);
                  }else if(pinCodeController.text.isEmpty){
                    showToast("Please enter a pin code", context);
                  }else if(pinCodeController.text.length != 6){
                    showToast("Please enter a valid pin code", context);
                  }else if(serviceOfferedController.text.isEmpty){
                    showToast("Please choose a service offered", context);
                  }else if(experienceController.text.isEmpty){
                    showToast("Please enter a experience", context);
                  }else{
                    _saveTech();
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  openDialog(){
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
                  getBottomSheetHeaderWithoutButton(context,   "Select Service Type"),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: listServiceData.length ,
                      physics: BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(0),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                              setState(() {
                                serviceOfferedController.text = listServiceData[index].name ?? "";
                              });
                            Navigator.pop(context);
                          },
                          child: getBottomSheetItemWithoutSelection(listServiceData[index].name ?? "", serviceOfferedController.text == "${listServiceData[index].name}", false)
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


  _saveTech() async {
    if (isOnline) {
      try {
        setState(() {
          _isLoading = true;
        });

        Map<String, String> jsonBody;

        if (isForEdit) {
          jsonBody = {
            "name":nameController.text,
            "company_name":companyNameController.text,
            "contact_no":numberController.text,
            "role_id":"2",
            "user_type":"user",
            "email":emailController.text,
            "area":areaController.text,
            "city":cityController.text,
            "state":stateController.text,
            "pincode":pinCodeController.text,
            "service":serviceOfferedController.text,
            "experience":experienceController.text,
            "is_active":"1",
            "user_id":getSet.userId ?? ""
          };
        } else {
          jsonBody = {
            "name": nameController.text,
            "company_name": companyNameController.text,
            "contact_no": numberController.text,
            "email": emailController.text,
            "area": areaController.text,
            "city": cityController.text,
            "state": stateController.text,
            "pincode": pinCodeController.text,
            "service": serviceOfferedController.text,
            "experience": experienceController.text,
            "role_id":"2",
            "user_type":"user",
          };
        }
        print("Display json body : \n$jsonBody");
        final url = Uri.parse(apiUrl + apiUpdateUser,);

        http.MultipartRequest request = http.MultipartRequest('POST', url);
        request.headers.addAll({"Authorization": getToken()});

        if (_selectedImage.isNotEmpty) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'profile_picture',
              _selectedImage,
            ),
          );
        } else {
          request.fields['profile_picture'] = _coverImage.toString();
        }

        request.fields.addAll(jsonBody);
        http.StreamedResponse response = await request.send();
        var responseBytes = await response.stream.toBytes();
        var responseString = utf8.decode(responseBytes);

        final statusCode = response.statusCode;
        Map<String, dynamic> data = jsonDecode(responseString);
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
            print("Failed to add technician : ${dataResponse.message}");
          }
        }
        setState(() {
          _isLoading = false;
        });
      } catch (e) {
        print("Failed to add technician : $e");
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

          if(serviceOfferedController.text.isNotEmpty)
          {
            for(int i =0; i < listServiceData.length; i++)
            {
              if(serviceOfferedController.text == listServiceData[i].name)
              {
                serviceOfferedController.text = listServiceData[i].name ?? "";
              }
            }
            setState(() {});
          }
          else
          {
            serviceOfferedController.text = listServiceData.first.name ?? "";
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
  @override
  void castStatefulWidget() {
    widget is AddTechnicianScreen;
  }
}
