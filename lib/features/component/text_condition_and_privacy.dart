// features/component/text_condition_and_privacy.dart

import 'package:authtask/core/helper_functions/route_navigation.dart';
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/app_routers.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextConditionAndPrivacy extends StatelessWidget {
  const TextConditionAndPrivacy({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        pushRoute(context, Routes.termsAndConditionsScreen);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
      text: 'تسجيلك، فإنك توافق على ',
      style: getRegularStyle(color: AppColors.textgray2, fontSize: 12.sp),
      children: [
        TextSpan(
          text: ' الشروط والأحكام',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
           recognizer: TapGestureRecognizer()
            ..onTap = () {
            },
        ),
        TextSpan(
          text: ' و\n',
          style: TextStyle(color: AppColors.grey),
        ),
        TextSpan(
          text: 'سياسة الخصوصية.',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
           recognizer: TapGestureRecognizer()
            ..onTap = () {
            },
        ),
      ],
        ),
      ),
        ],
      ),
    );
  }
}