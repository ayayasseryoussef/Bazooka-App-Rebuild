import 'package:bazooka_app_redesign/core/theme/app_colors.dart';
import 'package:flutter/widgets.dart';

abstract class AppStyles {
  static TextStyle styleBold = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
     color: AppColors.basicColor,
  );
  static TextStyle styleGreyRegular = const TextStyle(
    fontSize: 17.43,
    fontWeight: FontWeight.w500,
     color: AppColors.greyColor,
  );
  static TextStyle styleBlackRegular = const TextStyle(
    fontSize: 17.43,
    fontWeight: FontWeight.w500,
     color: AppColors.basicColor,
  );
  static TextStyle styleMedium12 = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.greyColor
  );
  }