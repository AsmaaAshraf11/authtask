// features/common/defaultButton.dart
import 'package:authtask/core/resources/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget defaultButton({required String text, required Function onPressed}) {
  return MaterialButton(
      minWidth: double.infinity,
      color: AppColors.primary,
      // const Color.fromARGB(255, 76, 144, 175),
      height: 52.h,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16))),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
        ),
      ),
      onPressed: () {
        onPressed();
      });
}
