import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/widgets/no_internet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../constant/colors.dart';
import '../../model/technician/TechnicianScreenResponseModel.dart';
import '../../widgets/common_widget.dart';

class TechnicianDetailScreen extends StatefulWidget {
  final TechnicianData getSet;
  const TechnicianDetailScreen({super.key,required this.getSet});

  @override
  BaseState<TechnicianDetailScreen> createState() => _TechnicianDetailScreenState();
}

class _TechnicianDetailScreenState extends BaseState<TechnicianDetailScreen> {
  TechnicianData getSet = TechnicianData();

  @override
  void initState() {
    getSet = (widget as TechnicianDetailScreen).getSet;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.pop(context);
          },
          child: getBackArrow(),
        ),
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        title: getTitle("Technician Detail".toUpperCase()),
        titleSpacing: 0,
      ),
      body: isOnline
          ? SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 82,
                        width: 82,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: textFieldBorder,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child:getSet.profilePicture == "" || getSet.profilePicture == null ?
                        ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(100),
                          child: Image.asset(
                            "assets/images/ic_profile_picture.png",
                            height: 60,
                            width: 60,
                          ),
                        ) :
                        ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(100),
                          child: CachedNetworkImage(
                            imageUrl: getSet.profilePicture ?? "",
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                Image.asset("assets/images/ic_placeholder_image.png", height: 82, width: 82, fit: BoxFit.cover,),
                            errorWidget: (context, url, error) {
                              return Image.asset("assets/images/ic_placeholder_image.png", height: 82, width: 82, fit: BoxFit.cover,);
                            },
                          ),
                        ),
                      ),
                    ),
                    Gap(16),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: getCommonCard(),
                      child: Column(
                        children: [
                          _getCommonCardRow("Name", getSet.name == "" ? "-" :getSet.name ?? "-" ),
                          Gap(10),
                          _getCommonCardRow("Contact no.", getSet.contactNo == "" ? "-" :getSet.contactNo ?? "-"),
                          Gap(10),
                          _getCommonCardRow(
                            "Email",
                            getSet.email == "" ? "-" :getSet.email ?? "-",
                          ),
                          Gap(10),
                          _getCommonCardRow("Company Name", getSet.companyName == "" ? "-" :getSet.companyName ?? "-"),
                          Gap(10),
                          _getCommonCardRow(
                            "Area",
                            getSet.area == "" ? "-" :getSet.area ?? "-",
                          ),
                          Gap(10),
                          _getCommonCardRow("City", getSet.city == "" ? "-" :getSet.city ?? "-"),
                          Gap(10),
                          _getCommonCardRow("State", getSet.state == "" ? "-" :getSet.state ?? "-"),
                          Gap(10),
                          _getCommonCardRow("Pin Code", getSet.pincode == "" ? "-" :getSet.pincode ?? "-"),
                          Gap(10),
                          _getCommonCardRow(
                            "Service Offered",
                            getSet.service == "" ? "-" :getSet.service ?? "-",
                          ),
                          Gap(10),
                          _getCommonCardRow("Earning Total", "${getSet.totalEarning}"),
                          Gap(10),
                          _getCommonCardRow("Experience", getSet.experience == "" ? "-" :getSet.experience ?? "-"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          : MyNoInternetWidget(() {}),
    );
  }

  Widget _getCommonCardRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 4, child: titleWidget(label)),
        Text(":  ", style: getBoldTextStyle(fontSize: 14)),
        Expanded(flex: 6, child: valueWidget(value)),
      ],
    );
  }

  @override
  void castStatefulWidget() {
    widget is TechnicianDetailScreen;
  }
}
