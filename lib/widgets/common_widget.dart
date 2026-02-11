import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constant/colors.dart';

double kEditTextCornerRadius = 6.0;
double kBorderRadius = 5.0;
double kButtonCornerRadius = 8.0;
double kButtonHeight = 42;
double kDropDownHeight = 32;
double contentSize = 14.0;
double titleSize = 18.0;
double textFiledSize = 16.0;

Widget getBackArrow({Color color = black}) {
  return Container(
    alignment: Alignment.centerLeft,
    margin: const EdgeInsets.only(left: 4, right: 4, top: 4, bottom: 4),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Image.asset(
        'assets/images/ic_back_button.png',
        width: 24,
        height: 24,
        color: color,
      ),
    ),
  );
}

Widget getCloseArrow() {
  return Container(
    alignment: Alignment.centerLeft,
    margin: const EdgeInsets.only(left: 4, right: 4, top: 4, bottom: 4),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Image.asset('assets/images/ic_close.png', width: 24, height: 24),
    ),
  );
}

Widget getTitle(String title, {Color color = black, double fontSize = 16}) {
  return Text(
    title,
    textAlign: TextAlign.start,
    style: TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: FontWeight.w600,
    ),
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
  );
}

Widget getTitleMultiline(
  String title, {
  Color color = black,
  double fontSize = 16,
}) {
  return Text(
    title,
    textAlign: TextAlign.start,
    style: TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: FontWeight.w600,
    ),
  );
}

getTitleTextStyle() {
  return TextStyle(fontWeight: FontWeight.w300, color: black, fontSize: 16);
}

TextStyle getLightTextStyle({Color color = black, double fontSize = 14}) {
  return TextStyle(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w300,
  );
}

TextStyle getRegularTextStyle({Color color = black, double fontSize = 14,FontWeight fontWeight = FontWeight.w400}) {
  return TextStyle(
    color: color,
    fontSize: fontSize,
    fontWeight: fontWeight,
  );
}

TextStyle getMediumTextStyle({Color color = black, double fontSize = 14}) {
  return TextStyle(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w500,
  );
}

TextStyle getSemiBoldTextStyle({Color color = black, double fontSize = 14}) {
  return TextStyle(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w600,
  );
}

TextStyle getBoldTextStyle({Color color = black, double fontSize = 14}) {
  return TextStyle(
    color: color,
    fontSize: fontSize,
    fontWeight: FontWeight.w700,
  );
}

Widget commonIconAndValueBuild(String iconName,String list,
    {double imageSize = 18,Color fontColor = blackLight,
     double fontSize = 12,FontWeight fontWeight = FontWeight.w500}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Image.asset(
        "assets/images/$iconName.png",
        height: imageSize,
        width: imageSize,
      ),
      const Gap(8),
      Expanded(child: Text(
        list,
        style: TextStyle(
          color: fontColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
        ),
      ))
    ],
  );
}

Widget titleWidget(String title) {
  return Text(
    title,
    style: TextStyle(
      color: titleColor,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    ),
  );
}

Widget valueWidget(
  String value, {
  Color fontColor = valueColor,
  double fontSize = 12,
      FontWeight fontWeight = FontWeight.w500
}) {
  return Text(
    value,

    style: TextStyle(
      color: fontColor,
      fontSize: fontSize,
      fontWeight: fontWeight,
    ),
  );
}

Column commonRowOfCard(String label, String value, {Color color = valueColor}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    children: [titleWidget(label),valueWidget(value,fontColor: color)],
  );
}

Widget getCommonPopMenuButton({
  bool isShowEditeOption = true,
  required void Function(String value) onSelected,
}) {
  return PopupMenuButton<String>(
    onSelected: onSelected,
    menuPadding: EdgeInsets.all(0),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(kButtonCornerRadius),
    ),
    offset: Offset(-15, 32),
    padding: EdgeInsets.all(0),
    itemBuilder: (BuildContext context) => [
      if (isShowEditeOption)
        PopupMenuItem<String>(
          value: 'edit',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Edit', style: getRegularTextStyle(fontSize: 16)),
              Gap(8),
              Image.asset("assets/images/ic_editProfile.png",width: 22,height: 22,)
            ],
          ),
        ),
      PopupMenuItem<String>(
        value: 'delete',
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Delete',
              style: getRegularTextStyle(fontSize: 16, color: red),
            ),
            Gap(8),
            Image.asset("assets/images/ic_delete.png",width: 20,height: 20,color: red,)
          ],
        ),
      ),
    ],
  );
}



Widget getCommonButton(String title, bool isLoading, void Function() onPressed,{double fontSize = 16 }){
  return TextButton(
    onPressed: onPressed,
    style: ButtonStyle(
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(kButtonCornerRadius)),
      ),
      backgroundColor: WidgetStateProperty.all<Color>(brandColor),
    ),
    child: isLoading
        ? const Padding(
      padding: EdgeInsets.only(top: 9,bottom: 8),
      child: SizedBox(width: 17,height: 17,child: CircularProgressIndicator(color: white,strokeWidth: 2)),
    )
        : Padding(
      padding: const EdgeInsets.only(top: 5,bottom: 5),
      child: Text(
        title,
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500, color: Colors.white, ),
      ),
    ),
  );
}

Widget getCommonButtonWithBorder(
  String title,
  bool isLoading,
  void Function() onPressed, {
  Color color = brandColor,
}) {
  return TextButton(
    onPressed: onPressed,
    style: ButtonStyle(
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(width: 1, color: color),
        ),
      ),
      backgroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
    ),
    child: isLoading
        ? Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 12),
            child: SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(color: color, strokeWidth: 2),
            ),
          )
        : Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ),
  );
}

Widget getCommonButtonWithIcon(String title, String image, bool isLoading, void Function() onPressed, {Color bgColor = brandColor, bool isLeftRightSideIcon = true, bool isSmallFont = false, double imageSize = 20,double borderRadius = 10, EdgeInsets? padding}){
  return TextButton(
    onPressed: onPressed,
    style: ButtonStyle(
      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
      ),
      backgroundColor: WidgetStateProperty.all<Color>(bgColor),
    ),
    child: isLoading
        ? Padding(
      padding: padding ?? EdgeInsets.only(top: 10,bottom: 10),
      child: SizedBox(width: 16,height: 16,child: CircularProgressIndicator(color: white,strokeWidth: 2)),
    )
        : Padding(
      padding: padding ?? const EdgeInsets.only(top: 4, bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Visibility(
            visible: !isLeftRightSideIcon,
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              child: Image.asset(image, height: imageSize, width: imageSize, color: white,),
            ),
          ),
          Flexible(
            child: Text(
              title,
              style: TextStyle(fontSize: isSmallFont ? 12 : 14, fontWeight: FontWeight.w600, color: white,),
              textAlign: TextAlign.center,
            ),
          ),
          Visibility(
            visible: isLeftRightSideIcon,
            child: Container(
              margin: const EdgeInsets.only(left: 8),
              child: Image.asset(image, height: imageSize, width: imageSize, color: white,),
            ),
          ),
        ],
      ),
    ),
  );
}


Widget commonSearchTextField(
  TextEditingController controller,
  String hintText,
  Function(String)? onChanged,
  Function(String)? onFieldSubmitted,
  VoidCallback? closeTap,
) {
  return TextFormField(
    controller: controller,
    cursorColor: black,
    textInputAction: TextInputAction.search,
    onChanged: onChanged,
    onFieldSubmitted: onFieldSubmitted,
    onTapOutside: (value) {
      FocusManager.instance.primaryFocus?.unfocus();
    },
    decoration: InputDecoration(
      filled: true,
      fillColor: searchColor,
      hintText: hintText,
      prefixIcon: Padding(
        padding: const EdgeInsets.all(12),
        child: Icon(Icons.search),
      ),
      suffixIcon: controller.text.isNotEmpty
          ? GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => closeTap?.call(),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Image.asset(
                  'assets/images/ic_close.png',
                  height: 18,
                  width: 18,
                  color: black,
                ),
              ),
            )
          : null,
    ),
  );
}

Widget commonSearchTextFieldVoter(
  TextEditingController controller,
  String hintText,
  Function(String)? onChanged,
  Function(String)? onFieldSubmitted,
  VoidCallback? closeTap, {
  FocusNode? focusNode,
}) {
  return Container(
    height: 55,
    color: white,
    padding: EdgeInsets.symmetric(horizontal: 16),
    child: Container(
      height: 45,
      margin: EdgeInsets.symmetric(vertical: 5),
      child: TextFormField(
        controller: controller,
        cursorColor: black,
        focusNode: focusNode,
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        onFieldSubmitted: onFieldSubmitted,
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: white,
          hintText: hintText,
          hintStyle: getRegularTextStyle(fontSize: 12, color: searchColor),
          contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          // prefixIcon: Padding(
          //   padding: const EdgeInsets.all(6),
          //   child: Icon(Icons.search),
          // ),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => closeTap?.call(),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Image.asset(
                      'assets/images/ic_close.png',
                      height: 18,
                      width: 18,
                      color: Colors.black,
                    ),
                  ),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(4),
              bottomLeft: Radius.circular(4),
            ),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(4),
              bottomLeft: Radius.circular(4),
            ),
            borderSide: BorderSide(color: colorSearchBorder),
          ),
        ),
      ),
    ),
  );
}

Widget getBottomSheetHeaderWithoutButton(BuildContext context, String title) {
  return Container(
    margin: EdgeInsets.only(top: 6),
    width: MediaQuery.of(context).size.width,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 2,
          width: 50,
          alignment: Alignment.center,
          color: gray,
          margin: const EdgeInsets.only(top: 6, bottom: 6),
        ),
        Container(
          margin: const EdgeInsets.only(top: 10, bottom: 10),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: brandColor,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
  );
}

Widget getBottomSheetHeaderWithButton(BuildContext context, String title) {
  return Container(
    margin: EdgeInsets.only(top: 6),
    width: MediaQuery.of(context).size.width,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10, bottom: 10),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: brandColor,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        GestureDetector(onTap: ()=>Navigator.pop(context),child: Image.asset("assets/images/ic_close.png",height: 20,width: 20,))
      ],
    ),
  );
}

Widget getBottomSheetItemWithoutSelection(String title,bool isSelected,bool isDividerVisible) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 12),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isSelected ? brandColor : black,
            fontSize: 14,
          ),
        ),
      ),
      Container(
        height: 1,
        color: isDividerVisible ? Colors.transparent : borderGray,
      ),
    ],
  );
}

int? extractLeadingNumber(String input) {
  final RegExp regExp = RegExp(r'^\d+');
  final Match? match = regExp.firstMatch(input);

  if (match != null) {
    return int.parse(match.group(0)!);
  }

  // Return null if no number is found at the beginning
  return null;
}

Future<void> launchDialer(String phoneNumber) async {
  final Uri telUri = Uri(scheme: 'tel', path: phoneNumber);

  if (await canLaunchUrl(telUri)) {
    await launchUrl(telUri);
  } else {
    throw 'Could not launch $telUri';
  }
}
getCommonCardWithoutShadow(color){
  return BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(kButtonCornerRadius),
  );
}
getCommonCard({Border? border}){
  return BoxDecoration(
    color: white,
    borderRadius: BorderRadius.circular(kButtonCornerRadius),
    border:border,
    boxShadow: [
      BoxShadow(
        color: cardBgColor, //color of shadow
        spreadRadius: 5, //spread radius
        blurRadius: 9, // blur radius
        offset: const Offset(0, 2), // changes position of shadow
      )
    ],
  );
}



getTextfiledStyleBold() {
  return TextStyle(fontWeight: FontWeight.w600, color: black, fontSize: 16);
}
getTextfiledStyle() {
  return TextStyle(fontWeight: FontWeight.w400, color: black, fontSize: 16);
}

Widget getDownArrow({double iconPadding = 18, Color iconColor = grayDark}){
  return Padding(
    padding: EdgeInsets.all(iconPadding),
    child: Image.asset("assets/images/ic_down.png", height: 16, width: 16, color: iconColor,),
  );
}

Widget circularProgress({Color progressColor = gray, double circlePadding = 16}){
  return Container(
    height: 18,
    width: 18,
    padding: EdgeInsets.all(circlePadding),
    child: CircularProgressIndicator(color: progressColor, strokeWidth: 2,),
  );
}

Widget getFilterChip(String title, String matchedTitle, VoidCallback? onCloseClick, {bool isDisplayClose = true}){
  return Container(
    alignment: Alignment.center,
    margin: const EdgeInsets.only(right: 6),
    decoration: BoxDecoration(
      color: matchedTitle != title ? brandColor.withValues(alpha: 0.1) : white,
      borderRadius: const BorderRadius.all(Radius.circular(32)),
      border: Border.all(color: matchedTitle != title ? brandColor : borderGray, width: 2),
    ),
    padding: const EdgeInsets.only(left: 12),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: getMediumTextStyle(fontSize: 12, color: matchedTitle != title ? brandColor : gray),
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.start,
        ),
        const Gap(8),
        matchedTitle == title
            ? Image.asset("assets/images/ic_down.png", height: 18, width: 18, color: gray)
            : isDisplayClose ?
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            onCloseClick?.call();
          },
          child: Image.asset("assets/images/ic_close.png", height: 16, width: 16, color: black,),
        ) : Image.asset("assets/images/ic_down.png", height: 18, width: 18, color: gray),
        const Gap(8),
      ],
    ),
  );
}

BoxDecoration boxDecoration(bool isSelected){
  return isSelected
      ? BoxDecoration(
      color: black,
      borderRadius: BorderRadius.circular(32)
  )
      : BoxDecoration(
      color: white,
      borderRadius: BorderRadius.circular(32),
      border: Border.all(width: 0.7,color: gray)
  );
}