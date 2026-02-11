import 'dart:convert';
import 'dart:io';

import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonModel.dart';
import '../../model/CommonResponseModel.dart';
import '../../model/technician/TechnicianScreenResponseModel.dart';
import '../../widgets/common_widget.dart';

class AddUserScreen extends StatefulWidget {
  final bool isEdit;
  final TechnicianData getSet;
  const AddUserScreen({super.key, required this.isEdit , required this.getSet});

  @override
  BaseState<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends BaseState<AddUserScreen> {
  bool _isLoading = false;
  bool isForEdit = false;

  TechnicianData getSet = TechnicianData();

 List<CommonValueModel> listUserType = [
   CommonValueModel(displayValue: "Master Admin", passValue: "masters", dayId: "1"),
   CommonValueModel(displayValue: "Admin", passValue: "admin", dayId: "3"),
   CommonValueModel(displayValue: "Technician", passValue: "user", dayId: "2"),
 ];

  List<CommonValueModel> listUserStatus = [
    CommonValueModel(displayValue: "Active", passValue: "Active", dayId: "1"),
    CommonValueModel(displayValue: "InActive", passValue: "inActive", dayId: "2"),
  ];

  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController rollIdController = TextEditingController(text: "Admin");
  TextEditingController isActiveController = TextEditingController(text: "Active");

String userType = "admin";
String selectedRoleId = "3";
String selectedIsActive = "1";

  String _selectedImage = "";
  String _coverImage = "";
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    isForEdit = (widget as AddUserScreen).isEdit;
    _setData();
    super.initState();
  }

  _setData(){
    if(isForEdit){
      getSet = (widget as AddUserScreen).getSet;
      nameController.text = getSet.name ?? "";
      numberController.text = getSet.contactNo ?? "";
      emailController.text = getSet.email ?? "";

      userType = getSet.userType == "" ? "masters" : getSet.userType ?? "";

      selectedRoleId = getSet.roleId ?? "";
      rollIdController.text = getSet.roleId  == "3" ? "Admin" : getSet.roleId  == "2" ?  "Technician" :  "Master Admin";

      selectedIsActive = getSet.isActive ?? "";
      isActiveController.text = getSet.isActive  == "1" ? "Active" : "InActive";
      _coverImage = getSet.profilePicture ?? "";
    }
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = image.path;
      });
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
        titleSpacing: 0,
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        title: (widget as AddUserScreen).isEdit == true
            ? getTitle("update user".toUpperCase())
            : getTitle("Add user".toUpperCase()),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 8),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Column(
                        children: [
                          _coverImage.isNotEmpty?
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
                                  child:CachedNetworkImage(
                                    imageUrl: _coverImage,
                                    fit: BoxFit.cover,
                                    placeholder: (_, __) =>
                                     Image.asset("assets/images/ic_placeholder_image.png"),
                                    errorWidget: (_, __, ___) =>
                                        Image.asset("assets/images/ic_placeholder_image.png"),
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
                          _selectedImage.isNotEmpty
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
                      decoration: InputDecoration(labelText: "User Name"),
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
                    TextField(
                      onTap: ()=>openDialog(1),
                      readOnly: true,
                      controller: rollIdController,
                      decoration: InputDecoration(
                        labelText: "User Role",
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
                    const Gap(50),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: getCommonButton("Submit", _isLoading, () {
                if(nameController.text.isEmpty){
                  showToast("Please enter a full name", context);
                }else if(numberController.text.isEmpty){
                  showToast("Please enter a mobile number", context);
                }else if(numberController.text.length <= 7 || numberController.text.length >= 13){
                  showToast("Please enter a valid mobile number", context);
                }else{
                  _saveUser();
                }
              }),
            ),
          ],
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
                  getBottomSheetHeaderWithoutButton(context, isFor == 1 ?  "Select User Role" : "Select status"),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: isFor == 1 ? listUserType.length : listUserStatus.length,
                      physics: BouncingScrollPhysics(),
                      padding: const EdgeInsets.all(0),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              setState(() {
                                if(isFor == 1 ){
                                rollIdController.text = listUserType[index].displayValue;
                                selectedRoleId = listUserType[index].dayId;
                                userType = listUserType[index].passValue;
                                }else{
                                  isActiveController.text = listUserStatus[index].displayValue;
                                  selectedIsActive = listUserStatus[index].dayId;
                                }
                              });
                              Navigator.pop(context);
                            },
                            child:isFor == 1 ?
                            getBottomSheetItemWithoutSelection(listUserType[index].displayValue, selectedRoleId  == listUserType[index].dayId, false)
                                :  getBottomSheetItemWithoutSelection(listUserStatus[index].displayValue, selectedIsActive == listUserStatus[index].dayId, false)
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


  _saveUser() async {
    if (isOnline) {
      try {
        setState(() {
          _isLoading = true;
        });

        Map<String, String> jsonBody;

        if (isForEdit) {
          jsonBody = {
            "role_id":selectedRoleId,
            "user_type":userType,
            "is_active":selectedIsActive,
            "user_id":getSet.userId ?? "",
             "name":nameController.text,
            "company_name":getSet.companyName ?? '',
            "contact_no":numberController.text,
            "email":emailController.text,
            "area":getSet.area ?? "",
            "city":getSet.city ?? "",
            "state":getSet.state ?? "",
            "pincode":getSet.pincode ?? "",
            "service":getSet.service ?? "",
            "experience":getSet.experience ?? "",
          };
        } else {
          jsonBody = {
            "name": nameController.text,
            "contact_no": numberController.text,
            "role_id":selectedRoleId,
            "email": emailController.text,
            "is_active":selectedIsActive,
            "user_type":userType,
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
            print("Failed to add user : ${dataResponse.message}");
          }
        }
        setState(() {
          _isLoading = false;
        });
      } catch (e) {
        print("Failed to add user : $e");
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
    widget is AddUserScreen;
  }
}
