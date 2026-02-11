import 'package:ac_service/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

import '../constant/colors.dart';

class ShimmerWidget extends StatelessWidget {
  final Widget child;
  const ShimmerWidget({super.key,required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      enabled: true,
      child: child,
    );
  }
}

Widget listLoadingPlaceholder(){
  return ListView.builder(
    itemCount: 10,
    shrinkWrap: true,
    physics: BouncingScrollPhysics(),
    itemBuilder: (context, index) {
      final mediaQueryData = MediaQuery.of(context);
      return Container(
        margin: EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 16),
        padding: EdgeInsets.all(14),

        decoration: getCommonCard(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ShimmerWidget(
                     child: Container(
                      height: 26,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(4)
                      ),
                    ),
                  ),
                ),
                Gap( 22),
                ShimmerWidget(
                  child: Container(
                    width: 82,
                    height: 22,
                    decoration: BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.circular(kButtonCornerRadius)
                    ),
                  ),
                ),
                Gap(16),
                ShimmerWidget(
                  child: Container(
                    width: 10,
                    height: 26,
                    decoration: BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.circular(8)
                    ),
                  ),
                ),
                Gap(8),
              ],
            ),
            Gap(10),
            for(int i = 0 ; i < 6 ; i++)
            Container(
              margin: EdgeInsets.only(top: 6,bottom: 6),
              child: Row(
                children: [
                  ShimmerWidget(
                    child: Container(
                      width: 20,
                      height: 18,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(kButtonCornerRadius)
                      ),
                    ),
                  ),
                  Gap(8),
                  ShimmerWidget(
                   child: Container(
                     width:  mediaQueryData.size.width/3.5,
                     height: 18,
                     decoration: BoxDecoration(
                         color: white,
                         borderRadius: BorderRadius.circular(4)
                     ),
                   ),
                  ),
                ],
              ),
            ),
            const Gap(8),
            Row(
              children: [
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 18,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(4)
                      ),
                    ),
                  ),
                ),
                Gap(16),
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 18,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(4)
                      ),
                    ),
                  ),
                ),
            ],),
            const Gap(10),
            ShimmerWidget(
              child: Container(
                height: 18,
                width:  mediaQueryData.size.width/2,
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
             ),
          ],
        ),
      );
    },
  );
}

Widget detailsLoadingPlaceholder(){
  return ListView.builder(
    itemCount: 5,
    shrinkWrap: true,
    physics: BouncingScrollPhysics(),
    itemBuilder: (context, index) {
    return ShimmerWidget(
      child: Container(
        height: 152,
        margin: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
        width: double.infinity,
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(kButtonCornerRadius),
        ),
      ),
    );
  },);

}

Widget smallBannerLoadingPlaceholder(){
  return ListView.builder(
    itemCount: 15,
    shrinkWrap: true,
    physics: BouncingScrollPhysics(),
    itemBuilder: (context, index) {
      return ShimmerWidget(
        child: Container(
          height: 50,
          margin: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
          width: double.infinity,
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(kButtonCornerRadius),
          ),
        ),
      );
    },);

}

Widget dashboardScreenLoadingPlaceholder(){
  return SingleChildScrollView(
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Shimmer.fromColors(
                baseColor: pendingColor.withValues(alpha: 0.3),
                highlightColor: pendingColor.withValues(alpha: 0.1),
                enabled: true,
                child: dynamicContainerBuild(70),
              ),
            ),
            Expanded(
              child: Shimmer.fromColors(
                baseColor: inProgressColor.withValues(alpha: 0.3),
                highlightColor: inProgressColor.withValues(alpha: 0.1),
                enabled: true,
                child: dynamicContainerBuild(70),
              ),
            ),
            Expanded(
              child: Shimmer.fromColors(
                baseColor: completedBg,
                highlightColor: completedBg.withValues(alpha: 0.1),
                enabled: true,
                child: dynamicContainerBuild(70),
              ),
            ),
          ],
        ),
        const Gap(18),
        dynamicContainerBuild(80),
        const Gap(18),
        dynamicContainerBuild(40),
        dynamicContainerBuild(300)

      ],
    ),
  );
}

Widget profileScreenLoadingPlaceholder(){
  return Column(
    children: [
      Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.all( 12),
        decoration: getCommonCard(border: Border(bottom: BorderSide(color: brandColor,width: 5))),
        child: Row(
          children: [
            ShimmerWidget(
              child: Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                    color: white,
                    border: Border.all(
                      color: textFieldBorder,
                    ),
                    shape: BoxShape.circle
                ),
              ),
            ),
            const Gap(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerWidget(
                    child: Container(
                      width: 100,
                      height: 18,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(4)
                      ),
                    ),
                  ),
                  const Gap(10),
                  ShimmerWidget(
                    child: Container(
                      width: 90,
                      height: 24,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(15)
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gap(10),
            ShimmerWidget(
              child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                    color: white,

                    border: Border.all(
                      color: textFieldBorder,
                    ),
                    borderRadius: BorderRadius.circular(10)
                ),
              ),
            ),
          ],
        ),
      ),
      dynamicContainerBuild(50),
      dynamicContainerBuild(50),
      dynamicContainerBuild(70),
      dynamicContainerBuild(50),

    ],
  );
}

ShimmerWidget dynamicContainerBuild(double height) {
  return ShimmerWidget(
    child: Container(
    height: height,
      margin: EdgeInsets.only(left: 10,right: 10,top: 8,bottom: 8),
      width: double.infinity,
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(kButtonCornerRadius),
      ),
    ),
    );
}

Widget leadLoading(){
  return ListView.builder(
    itemCount: 10,
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    padding: const EdgeInsets.only(bottom: 100),
    itemBuilder: (context, index) {

      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(kButtonCornerRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              spreadRadius: 5, //spread radius
              blurRadius: 9, // blur radius
              offset: const Offset(0, 2),
            )
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: white,
                      ),
                    ),
                  ),
                ),
                const Gap(40),
                ShimmerWidget(
                  child: Container(
                    width: 40,
                    height: 16,
                    color: white,
                  ),
                )
              ],
            ),
            const Gap(10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                ShimmerWidget(
                  child: Container(
                    height: 18,
                    width: 18,
                    color: white,
                  ),
                ),

                const Gap(10),
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: white,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const Gap(10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                ShimmerWidget(
                  child: Container(
                    height: 18,
                    width: 18,
                    color: white,
                  ),
                ),

                const Gap(10),
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: white,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const Gap(10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                ShimmerWidget(
                  child: Container(
                    height: 18,
                    width: 18,
                    color: white,
                  ),
                ),

                const Gap(10),
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: white,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const Gap(10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                ShimmerWidget(
                  child: Container(
                    height: 18,
                    width: 18,
                    color: white,
                  ),
                ),

                const Gap(10),
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: white,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const Gap(10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                ShimmerWidget(
                  child: Container(
                    height: 18,
                    width: 18,
                    color: white,
                  ),
                ),

                const Gap(10),
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: white,
                      ),
                    ),
                  ),
                )
              ],
            ),
            const Gap(10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ShimmerWidget(
                  child: Container(
                    height: 18,
                    width: 18,
                    color: white,
                  ),
                ),
                const Gap(10),
                Expanded(
                  child: ShimmerWidget(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: white,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      );
    },
  );
}

