import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';

class CommonMenuItem {
  final int value;
  final String title;
  final Color? color;
  final String? image;

  CommonMenuItem({required this.value, required this.title, this.color, this.image});
}

class CommonValueModel{
  String displayValue;
  String passValue;
  String dayId;

  CommonValueModel({
    required this.displayValue,
    required this.passValue,
    required this.dayId
  });
}

class VariationModel{
  final String id = UniqueKey().toString();
  String variation;
  String location;
  String complains;

  VariationModel({required this.variation,required this.location,required this.complains});
}