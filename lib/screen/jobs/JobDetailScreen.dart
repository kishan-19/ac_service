
import 'dart:convert';

import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/screen/jobs/EndJobScreen.dart';
import 'package:ac_service/screen/jobs/InvoiceFormScreen.dart';
import 'package:ac_service/screen/jobs/Selected_technician_screen.dart';
import 'package:ac_service/screen/jobs/StartJobScreen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pretty_http_logger/pretty_http_logger.dart';

import '../../constant/api_end_point.dart';
import '../../constant/colors.dart';
import '../../model/CommonResponseModel.dart';
import '../../model/jobs/JobDetailsResponseModel.dart';
import '../../model/technician/TechnicianScreenResponseModel.dart';
import '../../utils/MessageHandler.dart';
import '../../utils/app_utils.dart';
import '../../widgets/ImagesGalleryView.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/no_internet.dart';
import '../../widgets/placeholder_tile.dart';

class JobDetailScreen extends StatefulWidget {
  final String jobId;
  const JobDetailScreen({super.key,required this.jobId});

  @override
  BaseState<JobDetailScreen> createState() => _JobDetailScreenState();
}

class _JobDetailScreenState extends BaseState<JobDetailScreen> {

   JobData jobData = JobData();
  late String selectedStatus;
  String selectedPaymentMethod = "";
  String jobTransferUserId = "";
  double totalReceiveAmount = 00;

   final Handler _handler = Handler();

  bool _isLoading = false;

TextEditingController userController = TextEditingController();
TextEditingController remarkController = TextEditingController();

// add payment controller
  TextEditingController addAmountController = TextEditingController();
  TextEditingController addPaymentDateController = TextEditingController();

  @override
  void initState() {
    _fetchJobDetailsList();
    selectedStatus = "Pending";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.pop(context);
          },
          child: getBackArrow(),
        ),
        title: getTitle("Job Detail".toUpperCase()),
        titleSpacing: 0,
        actionsPadding: EdgeInsets.only(right: 16),
        actions: [
          Visibility(visible:getIsAdmin() || getIsMasterAdmin(),child: GestureDetector( behavior: HitTestBehavior.opaque,onTap: ()=>openJobTransferDialog(),child: Image.asset("assets/images/ic_transfer.png",height: 22,width: 22,))),
        ],
      ),
      body: !isOnline ? MyNoInternetWidget(() {},) :SafeArea(
        child: RefreshIndicator(
          onRefresh: _refresh,
          color: brandColor,
          child:_isLoading ? detailsLoadingPlaceholder() :  Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ///cutomer info
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "Customer Info",
                                style: getSemiBoldTextStyle(
                                  color: black,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: getIsAdmin() || getIsMasterAdmin() ? () {
                                openStatusChangeDialog();
                              } : null,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(kButtonCornerRadius),
                                  color: getColorWithStatus(
                                    selectedStatus,
                                  ).withValues(alpha: 0.1),
                                ),
                                padding: const EdgeInsets.only(
                                  top: 4,
                                  bottom: 4,
                                  left: 8,
                                  right: 8,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      selectedStatus,
                                      style: getMediumTextStyle(
                                        color: getColorWithStatus(selectedStatus),
                                      ),
                                    ),
                                    Visibility(
                                      visible: getIsAdmin() || getIsMasterAdmin(),
                                      child: Container(
                                        margin: EdgeInsets.only(left: 4),
                                        child: Image.asset("assets/images/ic_down.png",width: 20,height: 20,color: getColorWithStatus(selectedStatus),)
                                        // Icon(
                                        //   Icons.arrow_drop_down,
                                        //   color: getColorWithStatus(selectedStatus),
                                        //   size: 24,
                                        // ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(8),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: getCommonCard(),
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              commonIconAndValueBuild("ic_user_icon",jobData.name != "" ?  jobData.name ?? "-" : "-"),
                              const Gap(10),
                              GestureDetector(
                               behavior: HitTestBehavior.opaque,
                               onTap: jobData.contactNo == "" ? null : () {
                                 launchDialer(jobData.contactNo ?? "-" );
                               },
                               child: commonIconAndValueBuild("ic_call",jobData.contactNo != "" ?  jobData.contactNo ?? "-" : "-")),
                              const Gap(10),
                              commonIconAndValueBuild("ic_location","${jobData.address}, ${jobData.city} - ${jobData.pincode}"),
                              const Gap(10),
                              commonIconAndValueBuild("ic_calendar",jobData.date != "" ? getApiDateFormat(jobData.date ?? "00-00-0000") : "-",imageSize: 16),
                            ],
                          ),
                        ),
                        ///Technician Info
                        Visibility(
                          visible: (getIsAdmin() == true || getIsMasterAdmin()== true) && jobData.technicianDetails?.name != null,
                          child: Container(
                            margin: EdgeInsets.only(top: 18),
                            child: Text(
                              "Technician Info",
                                style: getSemiBoldTextStyle(
                                  color: black,
                                  fontSize: 14,
                                ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: (getIsAdmin() == true || getIsMasterAdmin() == true) && jobData.technicianDetails?.name != null,
                          child: Container(
                            padding: EdgeInsets.all(12),
                            margin: EdgeInsets.only(top: 8),
                            decoration: getCommonCard(),
                            width:double.infinity,
                            child:Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                commonIconAndValueBuild("ic_user_icon",jobData.technicianDetails?.name == "" ? "-" : jobData.technicianDetails?.name ?? "-"),
                                const Gap(10),
                                commonIconAndValueBuild("ic_call",jobData.technicianDetails?.contactNumber == "" ? "-" : jobData.technicianDetails?.contactNumber ?? "-"),
                                const Gap(10),
                                commonIconAndValueBuild("ic_mail",jobData.technicianDetails?.email == "" ? "-" : jobData.technicianDetails?.email ?? "-"),
                                const Gap(10),
                                commonIconAndValueBuild("ic_company",jobData.technicianDetails?.companyName == "" ? "-" : jobData.technicianDetails?.companyName ?? "-"),
                                const Gap(10),
                                commonIconAndValueBuild("ic_location","${jobData.technicianDetails?.area ?? "-"}, ${jobData.technicianDetails?.city ?? ""}, ${jobData.technicianDetails?.state ?? ""} - ${jobData.technicianDetails?.pincode ?? ""}"),
                              ],
                            ),
                          ),
                        ),
                        const Gap(18),
                        ///Service Info
                        Text(
                          "Service Info",
                          style: getSemiBoldTextStyle(
                            color: black,
                            fontSize: 14,
                          ),
                        ),
                        const Gap(8),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: getCommonCard(),
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              commonIconAndValueBuild("ic_service",jobData.name == "" ? "-" : jobData.name ?? "-"),
                              const Gap(10),
                              commonIconAndValueBuild("ic_ac",jobData.acType == "" ? "-" : jobData.acType ?? "-"),
                              const Gap(10),
                              commonIconAndValueBuild("ic_rupee",jobData.amount == "" ? "-" : jobData.amount ?? "-"),
                              const Gap(10),
                              Visibility(visible: jobData.remarks != "" ,child: Container(margin: EdgeInsets.only(bottom: 10),child: commonIconAndValueBuild("ic_note",jobData.remarks == "" ? "-" : jobData.remarks ?? "-"))),
                              if(jobData.variations != null && jobData.variations!.isNotEmpty)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(child: titleWidget("Machine/Capacity")),
                                  const Gap(8),
                                  Expanded(child: titleWidget("Location")),
                                  const Gap(10),
                                  Expanded(child: titleWidget("Complaint")),
                                ],
                              ),
                              if(jobData.variations != null && jobData.variations!.isNotEmpty)
                              Divider(color: brandColor,),
                              if(jobData.variations != null && jobData.variations!.isNotEmpty)
                              ListView.builder(
                                itemCount: jobData.variations?.length,
                                shrinkWrap: true,
                                padding: EdgeInsets.only(bottom: 10),
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  final data = jobData.variations?[index];
                                return Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // valueWidget("${index + 1}"),
                                        // const Gap(24),
                                        Expanded(child: valueWidget(data?.variation == "" ? "-":data?.variation ?? "-")),
                                        const Gap(8),
                                        Expanded(child: valueWidget(data?.location == "" ? "-":data?.location ?? "-")),
                                        const Gap(10),
                                        Expanded(child: valueWidget(data?.complains == "" ? "-":data?.complains ?? "-")),
                                      ],
                                    ),
                                    Divider(color: brandColor,height: 12,)
                                  ],
                                );
                              },),
                              commonIconAndValueBuild("ic_stage",'Type : ${jobData.jobType == "" ? "-":jobData.jobType ?? "-"}'),
                              const Gap(10),
                              Visibility(
                                  visible: jobData.jobType?.toLowerCase() == "contract".toLowerCase(),
                                  child: Container(
                                      margin: EdgeInsets.only(bottom: 10),
                                      child: commonIconAndValueBuild("ic_contract",jobData.contractPeriod != null ?  jobData.contractPeriod ?? "-" : "-")
                                  )
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    "assets/images/ic_rupee.png",
                                    height: 18,
                                    width: 18,
                                  ),
                                  const Gap(8),
                                  Text(
                                    "Status : ",
                                    style: TextStyle(
                                      color: blackLight,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      jobData.paymentStatus ?? "",
                                      style: TextStyle(
                                        color: getColorWithPaymentStatus(jobData.paymentStatus ?? ""),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),

                        /// job request
                        Visibility(
                          visible:  selectedStatus != "Pending",
                          child: Container(
                            margin: EdgeInsets.only(top: 20),
                            child: Text(
                              "Job Request",
                              style: getSemiBoldTextStyle(
                                color: black,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                       for(JobRequests item in jobData.jobRequests ?? [])
                         Visibility(
                           visible: selectedStatus != "Pending",
                           child: Container(
                             padding: EdgeInsets.all(12),
                             margin: EdgeInsets.only(top: 8),
                             decoration: getCommonCard(),
                             width: double.infinity,
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 titleWidget("Start Job Date"),
                                 valueWidget(item.startDate == "" ?  "-" : getApiDateFormat(item.startDate ?? "00-00-0000")),
                                 const Gap(8),
                                 titleWidget("Start Job Remark"),
                                 valueWidget(item.remark == "" ?  "-" : item.remark ?? "-"),
                                 if(jobData.media?.startJob != null && jobData.media!.startJob!.isNotEmpty)
                                  Container(margin: EdgeInsets.only(bottom: 2,top: 8),child: titleWidget("Start Job Attached Photos")),
                                 if(jobData.media?.startJob != null && jobData.media!.startJob!.isNotEmpty)
                                 SingleChildScrollView(
                                   physics: BouncingScrollPhysics(),
                                   scrollDirection: Axis.horizontal,
                                   child: Row(
                                     children: List.generate(jobData.media!.startJob!.length + 1, (index) {
                                       if(index == jobData.media?.startJob?.length){
                                         return GestureDetector(
                                           behavior: HitTestBehavior.opaque,
                                           onTap: ()=> startActivity(context, ImageGalleryView(images: jobData.media?.startJob ?? [])),
                                           child: Container(
                                             height: 80,
                                             width: 80,
                                             decoration: BoxDecoration(
                                             color: gray.withValues(alpha: 0.35),
                                               borderRadius: BorderRadiusGeometry.circular(8)
                                             ),
                                             child: Column(
                                               mainAxisAlignment: MainAxisAlignment.center,
                                               crossAxisAlignment: CrossAxisAlignment.center,
                                               children: [
                                                 Image.asset("assets/images/ic_gallery.png", height: 28, width: 28,color: gray),
                                                 const Gap(4),
                                                 Text("View",style:TextStyle(fontWeight: FontWeight.w500,color: blackLight),)
                                               ],
                                             ),
                                           ),
                                         );
                                       }
                                       return GestureDetector(
                                         onTap: ()=>
                                           startActivity(context, ImageGalleryView(images: jobData.media?.startJob ?? [],initialIndex: index)),
                                           child: Container(
                                              height: 80,
                                              width: 80,
                                              margin: const EdgeInsets.only(bottom: 4,right: 6,top: 4,),
                                              child: ClipRRect(
                                                borderRadius: BorderRadiusGeometry.circular(8),
                                                child:(jobData.media?.startJob?[index].url == null || jobData.media?.startJob?[index].url == "")
                                                    ? Image.asset("assets/images/ic_placeholder_image.png", height: 82, width: 82, fit: BoxFit.cover,)
                                                    : CachedNetworkImage(
                                                  imageUrl: jobData.media?.startJob?[index].url ?? "",
                                                  fit: BoxFit.cover,
                                                  placeholder: (context, url) =>
                                                   Image.asset("assets/images/ic_placeholder_image.png", height: 82, width: 82, fit: BoxFit.cover,),
                                                  errorWidget: (context, url, error) {
                                                    return Image.asset("assets/images/ic_placeholder_image.png", height: 82, width: 82, fit: BoxFit.cover,);
                                                  },
                                                ),
                                              ),
                                         ),
                                       );
                                     },)
                                   ),
                                 ),
                                 Visibility(visible: item.endDate != "",child: Container(margin: EdgeInsets.only(top: 8),child: titleWidget("End Job Date"))),
                                 Visibility(visible: item.endDate != "",child: valueWidget(item.endDate == "" ?  "-" : getApiDateFormat(item.endDate ?? "00-00-0000"))),
                                 Visibility(visible: item.endJobRemark != "" && item.endJobRemark != null,child: Container(margin: EdgeInsets.only(top: 8),child: titleWidget("End Job Remark"))),
                                 Visibility(visible: item.endJobRemark != "" && item.endJobRemark != null,child: valueWidget(item.endJobRemark == "" ?  "-" : item.endJobRemark ?? "-")),
                                 if(jobData.media?.endJob != null && jobData.media!.endJob!.isNotEmpty)
                                   Container(margin: EdgeInsets.only(bottom: 2,top: 8),child: titleWidget("End Job Attached Photos")),
                                 if(jobData.media?.endJob != null && jobData.media!.endJob!.isNotEmpty)
                                   SingleChildScrollView(
                                     physics: BouncingScrollPhysics(),
                                     scrollDirection: Axis.horizontal,
                                     child: Row(
                                         children: List.generate(jobData.media!.endJob!.length + 1, (index) {
                                           if(index == jobData.media?.endJob?.length){
                                             return GestureDetector(
                                               behavior: HitTestBehavior.opaque,
                                               onTap: ()=> startActivity(context, ImageGalleryView(images: jobData.media?.endJob ?? [])),
                                               child: Container(
                                                 height: 80,
                                                 width: 80,
                                                 decoration: BoxDecoration(
                                                     color: gray.withValues(alpha: 0.35),
                                                     borderRadius: BorderRadiusGeometry.circular(8)
                                                 ),
                                                 child: Column(
                                                   mainAxisAlignment: MainAxisAlignment.center,
                                                   crossAxisAlignment: CrossAxisAlignment.center,
                                                   children: [
                                                     Image.asset("assets/images/ic_gallery.png", height: 28, width: 28,color: gray),
                                                     const Gap(4),
                                                     Text("View",style:TextStyle(fontWeight: FontWeight.w400,color: blackLight),)
                                                   ],
                                                 ),
                                               ),
                                             );
                                           }
                                           return GestureDetector(
                                             onTap: ()=>
                                                 startActivity(context, ImageGalleryView(images: jobData.media?.endJob ?? [],initialIndex: index)),
                                             child: Container(
                                               height: 80,
                                               width: 80,
                                               margin: const EdgeInsets.only(bottom: 4,right: 6,top: 4,),
                                               child: ClipRRect(
                                                 borderRadius: BorderRadiusGeometry.circular(8),
                                                 child: (jobData.media?.endJob?[index].url == null || jobData.media?.endJob?[index].url == '')
                                                     ? Image.asset(
                                                   "assets/images/ic_placeholder_image.png",height: 82, width: 82,fit: BoxFit.cover)
                                                     : CachedNetworkImage(
                                                   imageUrl: jobData.media?.endJob?[index].url ?? "",
                                                   fit: BoxFit.cover,
                                                   placeholder: (context, url) =>
                                                       Image.asset("assets/images/ic_placeholder_image.png", height: 82, width: 82, fit: BoxFit.cover,),
                                                   errorWidget: (context, url, error) {
                                                     return Image.asset("assets/images/ic_placeholder_image.png", height: 82, width: 82, fit: BoxFit.cover,);
                                                   },
                                                 ),
                                               ),
                                             ),
                                           );
                                         },)
                                     ),
                                   ),
                               ],
                             ),
                           ),
                         ),
                        const Gap(16),
                        Text(
                          "Receive Payment",
                          style: getSemiBoldTextStyle(
                            color: black,
                            fontSize: 14,
                          ),
                        ),
                        const Gap(8),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: getCommonCard(),
                          child:
                          (jobData.paymentHistory == null ||
                              jobData.paymentHistory!.isEmpty)
                              ?
                             _commNotFoundDetailsScreenBuild("Not Receive Payment")
                              :
                          Column(
                            children: [
                             ListView.builder(
                               itemCount: jobData.paymentHistory?.length,
                               shrinkWrap: true,
                               physics: const NeverScrollableScrollPhysics(),
                               itemBuilder: (context, index) {
                                 final list = jobData.paymentHistory?[index];
                               return Padding(
                                 padding: const EdgeInsets.symmetric(vertical: 2.0),
                                 child: Row(
                                   children: [
                                     Expanded(child: titleWidget("${list?.date} (${list?.mode})",)),
                                     valueWidget("${list?.amount} ₹"),
                                   ],
                                 ),
                               );
                             },),
                              Divider(color: gray,),
                              Row(
                              children: [
                               Expanded(child: Text("Total Receive Payment",style: getMediumTextStyle(fontSize: 12,color: green),)),
                                Text("${jobData.totalPaid} ₹",style: getSemiBoldTextStyle(fontSize: 12,color: green)),
                            ],
                          )
                            ],
                          )
                        ),
                        const Gap(16),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top:8,bottom:8,left:8,right: 8.0),
                child: Row(
                  children: [
                    Visibility(
                      visible:jobData.paymentStatus != "Paid",
                      child: Expanded(
                        child: getCommonButton(
                          "Add Payment",
                          false,
                              () async{
                                if(jobData.technicianDetails?.name == null){
                                  showToast("No technician assigned", context);
                                }else if(jobData.technicianDetails?.techId == sessionManager.getUserId() || getIsMasterAdmin() || getIsAdmin()){
                                 await openAddPaymentDialog();
                                }else{
                                  showToast("You are not assigned to this job", context);
                                }
                              },
                        ),
                      ),
                    ),

                    Visibility(
                      visible: selectedStatus == "Completed",
                      child: Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 8),
                          width: mediaQuerySize.width,
                          child: getCommonButton(
                            "Generate Invoice",
                            false, () {
                            if(jobData.technicianDetails?.techId == sessionManager.getUserId() || getIsAdmin() || getIsMasterAdmin()){
                            startActivity(context,  InvoiceFormScreen(getSet: jobData,));
                            }else{
                              showToast("You are not assigned to this job", context);
                            }
                          }
                          ),
                        ),
                      ),
                    ),
                    if (selectedStatus == "Pending")
                      Expanded(
                        child: Container(
                          width: mediaQuerySize.width,
                          margin: EdgeInsets.only(left: 8),
                          child: getCommonButton(
                            "Start Job",
                            false,
                                (){
                              if(jobData.technicianDetails?.name == null){
                                showToast("No technician assigned", context);
                              }else if(jobData.technicianDetails?.techId == sessionManager.getUserId()){
                              _redirectToStartJobScreen();
                              }else{
                                showToast("You are not assigned to this job", context);
                              }
                            }
                          ),
                        ),
                      ),
                    if (selectedStatus == "In Progress")
                      Expanded(
                        child: Container(
                          width: mediaQuerySize.width,
                          margin: EdgeInsets.only(left: 8),
                          child: getCommonButton(
                           "End Job",
                           false,
                               (){
                                 if(jobData.technicianDetails?.techId == sessionManager.getUserId()){
                                   _redirectToEndJobScreen();
                                 }else{
                                   showToast("You are not assigned to this job", context);
                                 }
                              }
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container _commNotFoundDetailsScreenBuild(String title) {
    return Container( height: 40,width:double.infinity, 
        alignment: Alignment.center, 
        child: Text(title,style: getSemiBoldTextStyle(fontSize: 12),)
    );
  }

   _redirectToStartJobScreen() async {
    final value = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StartJobScreen(jobId: jobData.jobId ?? ""),
      )
    );
    if (value == "success") {
      _handler.sendMessage(MessageFromHandler(500));
      _handler.sendMessage(MessageFromHandler(600));
      _fetchJobDetailsList();
    }
  }

 _redirectToEndJobScreen() async {
   final value = await Navigator.push(
     context,
     MaterialPageRoute(
       builder: (context) => EndJobScreen(getSet: jobData,),
     ),
   );

   if (value == "success") {
     _handler.sendMessage(MessageFromHandler(500));
     _handler.sendMessage(MessageFromHandler(600));
     _fetchJobDetailsList();
   }
  }

  Container getStatusBadgeWidget(String text) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: getColorWithStatus(text).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(kButtonCornerRadius),
      ),
      child: Text(
        text,
        style: getMediumTextStyle(color: getColorWithStatus(text)),
      ),
    );
  }

  Color getColorWithStatus(String status) {
    Color color = black;
    if (status == "Pending") {
      color = pendingColor;
    } else if (status == "In Progress") {
      color = inProgressColor;
    } else if (status == "Completed") {
      color = completedColor;
    }
    return color;
  }

  Color getColorWithPaymentStatus(String status) {
    Color color = black;
    if (status == "Partially Paid") {
      color = inProgressColor;
    } else if (status == "Paid") {
      color = completedFont;
    } else if (status == "Pending") {
      color = pendingColor;
    }
    return color;
  }

  openAddPaymentDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        bool isAddPaymentLoading = false;
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 18,
              right: 18,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: StatefulBuilder(builder: (context, paymentMethodState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    getBottomSheetHeaderWithButton(context,"Add Payment"),
                    const Gap(16),
                    TextFormField(
                      cursorColor: Colors.black,
                      controller: addAmountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Amount",
                      ),
                    ),
                    const Gap(16),
                    TextFormField(
                      controller: addPaymentDateController,
                      onTap: () async {
                        await _pickDate();
                      },
                      keyboardType: TextInputType.datetime,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "Date",
                        hintStyle: getMediumTextStyle(color: textFiledColor),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Image.asset(
                            "assets/images/ic_calendar.png",
                            height: 10,
                            width: 10,
                          ),
                        ),
                      ),
                    ),
                    const Gap(22),
                    Row(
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
                        // Gap(26),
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
                    Container(
                      margin: EdgeInsets.only(top: 20),
                        width: MediaQuery.of(context).size.width,
                        child: getCommonButton("Submit", isAddPaymentLoading, () {
                          final newPaymentAmount = double.tryParse(addAmountController.text) ?? 0;
                          final totalReceiveEarning = double.tryParse(jobData.totalPaid == "" ? "0" : jobData.totalPaid ?? "0" ) ?? 0;
                          final totalAmount = double.tryParse(jobData.amount == "" ? "0" : jobData.amount ?? "0" ) ?? 0;
                          if(addAmountController.text.isEmpty){
                            showToast("Please enter an amount", context);
                          }else if(addPaymentDateController.text.isEmpty){
                            showToast("Please select a payment date", context);
                          }else if(selectedPaymentMethod.isEmpty){
                            showToast("Please choose a payment method", context);
                          }
                          else if((totalReceiveEarning + newPaymentAmount) > totalAmount){
                            showToast("Payment exceeds the total amount of ₹${jobData.amount}",context,);
                          }
                          else{
                            paymentMethodState((){
                              isAddPaymentLoading = true;
                            });
                            _savePayment();
                          }
                        }
                        )
                    ),
                    const Gap(14),
                  ],
                );
              },)
            ),
          ),
        );
      },
    );
  }


  openJobTransferDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        bool isJobTransferLoading = false;
        return Padding(
          padding: EdgeInsets.only(
            left: 18,
            right: 18,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: StatefulBuilder(builder: (context, setjobTransferState) {
              return  Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  getBottomSheetHeaderWithButton(context,"Transfer Job"),
                  const Gap(16),
                  TextFormField(
                    onTap: () async {
                      final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const SelectTechnicianScreen()));

                      if (result != null && result is TechnicianData)
                      {
                        setState(() {
                          userController.text = result.name ?? "";
                          jobTransferUserId = result.userId ?? "";
                        });
                      }
                    },
                    readOnly: true,
                    controller: userController,
                    decoration: InputDecoration(
                      labelText: "Select Technician",
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.asset(
                          "assets/images/ic_down.png",
                          height: 10,
                          width: 10,
                        ),
                      ),
                    ),
                  ),
                  const Gap(16),
                  TextFormField(
                    cursorColor: Colors.black,
                    maxLines: 3,
                    controller: remarkController,
                    keyboardType: TextInputType.name,
                    decoration: const InputDecoration(
                      labelText: "Remark",
                      alignLabelWithHint: true,
                    ),
                  ),
                  const Gap(16),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: getCommonButton("Submit", isJobTransferLoading, () {
                      if(userController.text.isNotEmpty && jobTransferUserId.isEmpty){
                        showToast("Please select a Technician", context);
                      }else{
                        setjobTransferState((){
                          isJobTransferLoading = true;
                        });
                        _saveTransferJob();
                      }
                    }),
                  ),
                  const Gap(16),
                ],
              );
            },)
          ),
        );
      },
    );
  }

  openStatusChangeDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    getBottomSheetHeaderWithoutButton(context, "Select Status"),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        setState(() {
                          selectedStatus = "Pending";
                        });
                        Navigator.pop(context);
                      },
                      child: Row(
                        children: [
                          Image.asset(
                            selectedStatus == "Pending"
                                ? "assets/images/ic_checkbox_selected.png"
                                : "assets/images/ic_checkbox_un_selected.png",
                            height: 24,
                            width: 24,
                            color: pendingColor,
                          ),
                          const Gap(8),
                          Text(
                            "Pending",
                            style: getMediumTextStyle(
                              color: pendingColor,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.pop(context);
                        _redirectToStartJobScreen();
                      },
                      child: Row(
                        children: [
                          Image.asset(
                            selectedStatus == "In Progress"
                                ? "assets/images/ic_checkbox_selected.png"
                                : "assets/images/ic_checkbox_un_selected.png",
                            height: 24,
                            width: 24,
                            color: inProgressColor,
                          ),
                          const Gap(8),
                          Text(
                            "In Progress",
                            style: getMediumTextStyle(
                              color: inProgressColor,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.pop(context);
                        _redirectToEndJobScreen();
                      },
                      child: Row(
                        children: [
                          Image.asset(
                            selectedStatus == "Completed"
                                ? "assets/images/ic_checkbox_selected.png"
                                : "assets/images/ic_checkbox_un_selected.png",
                            height: 24,
                            width: 24,
                            color: completedColor,
                          ),
                          const Gap(8),
                          Text(
                            "Completed",
                            style: getMediumTextStyle(
                              color: completedColor,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  Future<void> _refresh() async{
    await _fetchJobDetailsList();
  }

  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      final formatted = getCommFormatedDate(pickedDate);
      setState(() {
        addPaymentDateController.text = formatted;
      });
    }
  }

  _fetchJobDetailsList() async {
    if (isOnline) {
      try {
          setState(() {
            _isLoading = true;
            });

        HttpWithMiddleware http = logger();
        final url = Uri.parse(apiUrl + apiJobDetails,);

          final  Map<String, String> jsonBody = {
            "job_id":(widget as JobDetailScreen).jobId,
          };


        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);
        final statusCode = response.statusCode;
        final body = response.body;
        Map<String, dynamic> user = jsonDecode(body);
        var dataResponse = JobDetailsResponseModel.fromJson(user);

        print("Display status code : $statusCode");

        if (statusCode == 200 && dataResponse.success == 1) {
          jobData = dataResponse.jobData ?? JobData();

          selectedStatus = jobData.status ?? "Pending";

          setState(() {
            _isLoading = false;
          });
        } else {
          showToast(dataResponse.message, context);
          setState(() {
            _isLoading = false;
          });
        }
      } catch (error) {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
        print("Failed to fetch  job details : $error");
      }
    } else {
      noInterNet(context);
    }
  }

  _savePayment() async {
    if (isOnline) {
      try {
        HttpWithMiddleware http = logger();
        Map<String, String> jsonBody = {
            "job_id":jobData.jobId ?? "",
            "mode":selectedPaymentMethod,
            "date":addPaymentDateController.text,
            "amount":addAmountController.text,
          };


        print("Display json body : \n$jsonBody");
        final url = Uri.parse(apiUrl + apiAddPayment,);

        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);

        final statusCode = response.statusCode;
        Map<String, dynamic> data = jsonDecode(response.body);
        var dataResponse = CommonResponseModel.fromJson(data);

        if (statusCode == 200 && dataResponse.success == 1) {
          showToast(dataResponse.message, context);
          Navigator.pop(context);
          _handler.sendMessage(MessageFromHandler(500));
          _handler.sendMessage(MessageFromHandler(600));
          _handler.sendMessage(MessageFromHandler(700));
          addAmountController.clear();
          addPaymentDateController.clear();
          selectedPaymentMethod = "";
          _fetchJobDetailsList();
        } else {
          if (dataResponse.message?.isNotEmpty ?? false) {
            showToast(dataResponse.message, context);
            print("Failed to add service : ${dataResponse.message}");
          }
        }
      } catch (e) {
        print("Failed to add job : $e");
      }
    } else {
      noInterNet(context);
    }
  }

  _saveTransferJob() async {
    if (isOnline) {
      try {
        HttpWithMiddleware http = logger();
        Map<String, String> jsonBody = {
          "job_id":jobData.jobId ?? "",
            "assigned_to":jobTransferUserId,
            // "remarks":remarkController.text,
        };


        print("Display json body : \n$jsonBody");
        final url = Uri.parse(apiUrl + apiTransferJob,);

        final response = await http.post(url,body: jsonBody,headers: {"Authorization": getToken()},);

        final statusCode = response.statusCode;
        Map<String, dynamic> data = jsonDecode(response.body);
        var dataResponse = CommonResponseModel.fromJson(data);

        if (statusCode == 200 && dataResponse.success == 1) {
          showToast(dataResponse.message, context);
          Navigator.pop(context);
          userController.clear();
          jobTransferUserId ="";
          remarkController.clear();
          _fetchJobDetailsList();
        } else {
          if (dataResponse.message?.isNotEmpty ?? false) {
            showToast(dataResponse.message, context);
            print("Failed to transefer job : ${dataResponse.message}");
          }
        }
      } catch (e) {
        print("Failed to transefer job : $e");
      }
    } else {
      noInterNet(context);
    }
  }
  @override
  void castStatefulWidget() {
    widget is JobDetailScreen;
  }
}
