import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:ac_service/network/base_class.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:http_parser/http_parser.dart';
import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonResponseModel.dart';
import '../../model/jobs/JobDetailsResponseModel.dart';
import '../../utils/app_utils.dart';
import '../../widgets/common_widget.dart';
import 'SignatureScreen.dart';

class EndJobScreen extends StatefulWidget {
  final JobData getSet;
  const EndJobScreen({super.key,required this.getSet});

  @override
  BaseState<EndJobScreen> createState() => _EndJobScreenState();
}

class _EndJobScreenState extends BaseState<EndJobScreen> {
   JobData  getSet = JobData();

  bool _isLoading = false;
  bool isCustomerActive = false;
  bool isTechnicianActive = false;

  TextEditingController dateTimeController = TextEditingController();
  TextEditingController remarkController = TextEditingController();
  TextEditingController totalPaymentController = TextEditingController();
  TextEditingController addPaymentController = TextEditingController();



   Uint8List? _customerSignatureBytes;   // ✅ Add this
   Uint8List? _technicianSignatureBytes; // ✅ Add this

  List<String> _images = []; // store multiple images
  final ImagePicker _picker = ImagePicker();


  String selectedPaymentMethod = "";
  @override
  void initState() {
    setValue();
    super.initState();
  }

  setValue(){
    getSet = (widget as EndJobScreen).getSet;
    totalPaymentController.text = getSet.amount ?? "00";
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
        title: getTitle("End Job".toUpperCase()),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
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
                  labelText: "End Job Date",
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
                readOnly: true,
                controller: totalPaymentController,
                keyboardType: TextInputType.number,
                onTapOutside: (value) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                decoration: InputDecoration(labelText: "Total Payment"),
              ),
              Visibility(
                visible: getSet.paymentStatus != "Paid",
                child: Container(
                  margin: EdgeInsets.only(top: 16),
                  child: TextFormField(
                    cursorColor: black,
                    controller: addPaymentController,
                    keyboardType: TextInputType.number,
                    onTapOutside: (value) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    decoration: InputDecoration(labelText: "Add Payment"),
                  ),
                ),
              ),
              Visibility(
                visible: getSet.paymentStatus != "Paid",
                child: StatefulBuilder(
                  builder: (BuildContext context, StateSetter paymentMethodState) {
                    return Container(
                        margin: EdgeInsets.only(top: 20,bottom: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () {
                                  paymentMethodState(() {
                                    selectedPaymentMethod = "Online";
                                  },);
                                },
                                child:
                                Container(
                                  padding: EdgeInsets.only(left: 8,right: 8,top: 0,bottom: 0),
                                  decoration: BoxDecoration(
                                      color: selectedPaymentMethod == "Online" ? brandColor : white,
                                      borderRadius: BorderRadiusGeometry.circular(50)
                                  ),
                                  child: Row(
                                    children: [
                                      Image.asset("assets/images/ic_upi.png",height: 39,width: 39),
                                      const Gap(8),
                                      Text("Online",style: getSemiBoldTextStyle(color: selectedPaymentMethod == "Online" ? white : black),)
                                    ],
                                  ),
                                )
                            ),
                            GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () {
                                  paymentMethodState(() {
                                    selectedPaymentMethod = "Cash";
                                  },);
                                },
                                child:
                                Container(
                                  padding: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
                                  decoration: BoxDecoration(
                                      color: selectedPaymentMethod == "Cash" ? brandColor : white,
                                      borderRadius: BorderRadiusGeometry.circular(50)
                                  ),
                                  child: Row(
                                    children: [
                                      Image.asset("assets/images/wallet.png",height: 22,width: 22,color: selectedPaymentMethod == "Cash" ? white : black,),
                                      const Gap(10),
                                      Text("Cash",style: getSemiBoldTextStyle(color: selectedPaymentMethod == "Cash" ? white : black),)
                                    ],
                                  ),
                                )
                            )
                          ],
                        ),
                        // Row(
                        //   crossAxisAlignment: CrossAxisAlignment.center,
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     GestureDetector(
                        //       behavior: HitTestBehavior.opaque,
                        //       onTap: () {
                        //         paymentMethodState(() {
                        //           selectedPaymentMethod = "Online";
                        //         },);
                        //       },
                        //       child: Column(
                        //         children: [
                        //           Container(
                        //             padding: EdgeInsets.all(2),
                        //             decoration: BoxDecoration(
                        //                 shape: BoxShape.circle,
                        //                 border: Border.all(width: 1,color: selectedPaymentMethod == "Online" ? brandColor  : gray.withValues(alpha: 0.2))
                        //             )
                        //             ,child: ClipRRect(borderRadius: BorderRadiusGeometry.circular(50),child: Image.asset("assets/images/upi.png",height: 42,width: 42,)),
                        //           ),
                        //           Gap(8),
                        //           Text("Online",style: getLightTextStyle(color: selectedPaymentMethod == "Online" ? brandColor : black),)
                        //         ],
                        //       ),
                        //     ),
                        //     Gap(26),
                        //     GestureDetector(
                        //       behavior: HitTestBehavior.opaque,
                        //       onTap: () {
                        //         paymentMethodState(() {
                        //           selectedPaymentMethod = "Cash";
                        //         },);
                        //       },
                        //       child: Column(
                        //         children: [
                        //           Container(
                        //             padding: EdgeInsets.all(8),
                        //             decoration: BoxDecoration(
                        //                 shape: BoxShape.circle,
                        //                 border: Border.all(width: 1,color: selectedPaymentMethod == "Cash" ? lightBlue  : gray.withValues(alpha: 0.2))
                        //             )
                        //             ,child: Image.asset("assets/images/wallet.png",height: 30,width: 30,),
                        //           ),
                        //           Gap(8),
                        //           Text("Cash",style : getLightTextStyle(color:selectedPaymentMethod == "Cash" ? lightBlue : black))
                        //         ],
                        //       ),
                        //     )
                        //   ],
                        // ),
                    );
                  }
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 16),
                child: TextFormField(
                  cursorColor: black,
                  maxLines: 3,
                  controller: remarkController,
                  keyboardType: TextInputType.text,
                  onTapOutside: (value) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  decoration: InputDecoration(labelText: "Remark",alignLabelWithHint: true,),
                ),
              ),
              const Gap(16),
              Container(
                padding: const EdgeInsets.all(8.0),
                decoration: getCommonCard(),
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
                                child: Image.asset("assets/images/ic_remove_circle.png",width: 22,height: 22,),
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
              const Gap(16),
              _customerSignatureBytes == null ?
              getCommonButtonWithIcon("Add Customer Signature", "assets/images/ic_add.png", false,() async {
                final bytes = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SignatureScreen(title: "Customer Signature"),
                  ),
                );

                if (bytes != null) {
                  setState(() {
                    _customerSignatureBytes = bytes;
                  });
                }
              },bgColor: green,isLeftRightSideIcon: false)
              :
              Row(
                children: [
                 Container(
                    height: 90,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: gray,
                        width: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image.memory(_customerSignatureBytes!)
                  ),
                  const Gap(10),
                  Expanded(child: Text("Customer Sign.",style: getSemiBoldTextStyle(),)),
                  const Gap(10),
                  getCommonButton("Remove", false, ()=> setState(() {
                    _customerSignatureBytes = null;
                  }),fontSize: 12)
                ],
              ),
              const Gap(16),
              _technicianSignatureBytes == null ?
              SizedBox(
                  child: getCommonButtonWithIcon("Add Technician Signature", "assets/images/ic_add.png", false,() async {
                    final bytes = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SignatureScreen(title: "Technician Signature"),
                      ),
                    );

                    if (bytes != null) {
                      setState(() {
                        _technicianSignatureBytes = bytes;
                      });
                    }
                  },bgColor: green,isLeftRightSideIcon: false))
                  :
              Row(
                children: [
                  Container(
                      height: 90,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: gray,
                          width: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.memory(_technicianSignatureBytes!)
                  ),
                  const Gap(10),
                  Expanded(child: Text("Technician Sign.",style: getSemiBoldTextStyle(),)),
                  const Gap(10),
                  getCommonButton("Remove", false, ()=> setState(() {
                    _technicianSignatureBytes = null;
                  }),fontSize: 12)
                ],
              ),
              const Gap(16),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: getCommonButton("Submit", _isLoading, () {
                  final receivePayment = double.tryParse(addPaymentController.text) ?? 0;
                  final totalAmount = double.tryParse(totalPaymentController.text) ?? 0;
                  final totalPaidAmount = double.tryParse(getSet.totalPaid ?? "00") ?? 0;

                  if(addPaymentController.text.isNotEmpty && selectedPaymentMethod.isEmpty &&  getSet.paymentStatus != "Paid"){
                    showToast("Please choose a payment method", context);
                  }else if( (totalPaidAmount + receivePayment) > totalAmount &&  getSet.paymentStatus != "Paid"){
                    showToast("Payment exceeds the total amount of ₹${getSet.amount}",context,);
                  } else  if (_customerSignatureBytes  == null) {
                    showToast("Please add customer signature", context);
                  }else if (_technicianSignatureBytes == null) {
                    showToast("Please add technician signature", context);
                  }else {
                      _callEndJobApi();
                  }
                }),
              )
            ],
          ),
        ),
      ),
    );
  }

   _callEndJobApi() async{
     if(isOnline)
     {
       try
       {
         setState(() {
           _isLoading = true;
         });


         Map<String, String> jsonBody;
         jsonBody = {
           "job_id": getSet.jobId ?? "",
           "end_date" : dateTimeController.text,
           "received_amount":addPaymentController.text,
           "mode":selectedPaymentMethod,
           "remark" : remarkController.text,
         };

         print("Display json body : \n$jsonBody");

         final url = Uri.parse(apiUrl + apiEndJob);
         http.MultipartRequest request = http.MultipartRequest('POST', url,);
         request.headers.addAll({"Authorization": getToken()});

         if(_customerSignatureBytes != null){
           request.files.add(http.MultipartFile.fromBytes(
             "customer_signature",
             _customerSignatureBytes!,
             filename: "customer_signature.png",
             contentType: MediaType('image', 'png'),
           ));
         }

         if(_technicianSignatureBytes !=null){
           request.files.add(http.MultipartFile.fromBytes(
             "technician_signature",
             _technicianSignatureBytes!,
             filename: "technician_signature.png",
             contentType: MediaType('image', 'png'),
           ));
         }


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
         print("display request files : ${jsonBody}");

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
         print("Failed to submit Job end : $e");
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

  @override
  void castStatefulWidget() {
    widget is EndJobScreen;
  }
}
