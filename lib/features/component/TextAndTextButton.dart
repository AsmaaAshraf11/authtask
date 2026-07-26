// features/component/TextAndTextButton.dart

import 'package:authtask/core/helper_functions/route_navigation.dart';
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:flutter/material.dart';

class TextAndTextButton extends StatelessWidget {
  final text1;
  final text2;
  final Route;

  const TextAndTextButton(
      {super.key,
      required this.text1,
      required this.text2,
      required this.Route
      });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.only(
          top: 20,
          // bottom: 30
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text1,
              style: getMediumStyle(
                  color: AppColors.grey),
            ),
            InkWell(
              onTap: () {
                pushRoute(
              context,Route ,
            );
              },
              child: Text(
                text2,
                style: getMediumStyle(
                    color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
