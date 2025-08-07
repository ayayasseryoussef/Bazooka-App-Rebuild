

import 'package:bazooka_app_redesign/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

Widget watchMore(){
  return  Text(
  "شاهد الكل",
  style: TextStyle(
  fontWeight: FontWeight.w300,
  color: AppColors.primaryColor,
  decoration: TextDecoration.underline,
  decorationColor: AppColors.primaryColor, decorationThickness: 2,
),
);
}