// features/component/text_divider.dart

import 'package:authtask/core/extension/extensions.dart';
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextDivider extends StatelessWidget {
  const TextDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        children: [
          Expanded(
              child: Divider(thickness: 1, color: AppColors.textgray3)),
          5.w.widthSizedBox,
          Text(
            'أو سجل الدخول باستخدام',
            style: getRegularStyle(fontSize: 12.sp, color: AppColors.textgray2),
          ),
          5.w.widthSizedBox,
          Expanded(
              child: Divider(thickness: 1, color: AppColors.textgray3)),
        ],
      ),
    );
  }
}
