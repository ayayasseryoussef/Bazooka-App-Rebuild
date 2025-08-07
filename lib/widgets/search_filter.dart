 import 'package:bazooka_app_redesign/core/theme/app_colors.dart';
import 'package:bazooka_app_redesign/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';

Widget searchAndFilterRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.primaryColor,
            ),
            padding: const EdgeInsets.all(10),
            child: const Icon(Icons.filter_alt, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColors.greyColor,
                  size: 20,
                ),
                hintText: "... ابحث عن طعام",
                hintStyle: AppStyles.styleGreyRegular,
                filled: true,
                fillColor: AppColors.lightgreyColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }