import 'package:flutter/material.dart';
import 'package:bazooka_app_redesign/core/theme/app_colors.dart';
import 'package:bazooka_app_redesign/core/theme/app_text_style.dart';


Widget dividerWithText(BuildContext context, String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 35), 
    child: Row(
      children: [
        const Expanded(
          child: Divider(thickness: 1, color: AppColors.greyColor),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(text, style: AppStyles.styleGreyRegular),
        ),
        const Expanded(
          child: Divider(thickness: 1, color: AppColors.greyColor),
        ),
      ],
    ),
  );
}
