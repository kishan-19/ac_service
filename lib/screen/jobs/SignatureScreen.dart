import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

import '../../constant/colors.dart';
import '../../widgets/common_widget.dart';

class SignatureScreen extends StatefulWidget {
  final String title;
  const SignatureScreen({super.key, required this.title});

  @override
  BaseState<SignatureScreen> createState() => _SignatureScreenState();
}

class _SignatureScreenState extends BaseState<SignatureScreen> {
  final GlobalKey<SfSignaturePadState> _signatureKey = GlobalKey();

  Future<Uint8List?> _getSignatureBytes() async {
    if (_signatureKey.currentState == null ||
        _signatureKey.currentState!.toPathList().isEmpty) {
      return null;
    }

    final ui.Image image = await _signatureKey.currentState!.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
          child: getBackArrow(),
        ),
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        title: getTitle((widget as SignatureScreen).title.toUpperCase()),
        actionsPadding: EdgeInsets.only(right: 16,top: 8,bottom: 8),
        actions: [
          Visibility(
            visible: _signatureKey.currentState != null && _signatureKey.currentState!.toPathList().isNotEmpty,
            child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: (){
                  _signatureKey.currentState?.clear();
                  setState(() {});
                },
                child: Container(
                  alignment: Alignment.center,
                    padding: EdgeInsets.only(right: 8,left: 8),
                    decoration:BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(50),
                  color: brandColor.withValues(alpha: 0.2)
                ),child: Text("Clear",style: getMediumTextStyle(color: brandColor),))),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                    margin: EdgeInsets.only(left: 18,right: 18),
                height: MediaQuery.of(context).size.height * 0.30,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: grayLightColor,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(kButtonCornerRadius),
                ),
                child: SfSignaturePad(
                  key: _signatureKey,
                  strokeColor: Colors.black,
                  backgroundColor: Colors.transparent,
                  minimumStrokeWidth: 3,
                  maximumStrokeWidth: 4,
                  onDrawStart: () {
                    setState(() {});
                    return false;
                  },
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(8),
            width: MediaQuery.of(context).size.width,
            child: getCommonButton("Submit", false, () async {
              final bytes = await _getSignatureBytes();
              if (bytes != null) {
                Navigator.pop(context, bytes);
              } else {
                  showToast("Please sign before submitting",context);
              }
            }),
          )
        ],

      ),
    );
  }
  @override
  void castStatefulWidget() {
    widget is SignatureScreen;
  }
}
