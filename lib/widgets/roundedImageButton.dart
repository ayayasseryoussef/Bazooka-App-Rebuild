// ignore_for_file: file_names

import 'package:flutter/material.dart';

Widget roundedImageButton(String imagePath, {required VoidCallback onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16), 
      child: Image.asset(
        imagePath,
        width: 240,
        height: 50,
        fit: BoxFit.cover,
      ),
    ),
  );
}
