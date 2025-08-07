 import 'package:bazooka_app_redesign/core/theme/app_colors.dart';
import 'package:bazooka_app_redesign/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';

Widget primaryButton(BuildContext context,String text,VoidCallback onPressed,) {
    return SizedBox(
width: MediaQuery.of(context).size.width/1.35,      
height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(text, style: AppStyles.styleBlackRegular.copyWith(color: AppColors.lightColor,fontWeight: FontWeight.w500)),
      ),
    );}