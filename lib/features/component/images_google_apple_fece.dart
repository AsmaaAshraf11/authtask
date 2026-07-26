// features/component/images_google_apple_fece.dart

import 'package:authtask/core/helper_functions/route_navigation.dart';
import 'package:authtask/core/resources/app_assets.dart';
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/app_routers.dart';
import 'package:flutter/material.dart';

class ImagesGoogleAppleFece extends StatelessWidget {
  const ImagesGoogleAppleFece({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onDoubleTap: () {
          },
          child: Padding(
            padding: EdgeInsets.all(15),
            child: CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.backgroundunselecte1,
                // height: 70,
                // width: 80,
                // decoration: BoxDecoration(
                //     color: AppColors.greenlight,
                //     shape: BoxShape.circle
                //    ),
                child: Image(image: AssetImage('${ImageAssets.apple}'),
                width: 30,
                height: 30,
                )
                ),
          ),
        ),
        GestureDetector(
          onDoubleTap: () {
          },
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: CircleAvatar(
                   radius: 25,
                    backgroundColor: AppColors.backgroundunselecte1,
                    //borderRadius: BorderRadius.circular(10)
                child: Image.asset(ImageAssets.face,width: 50,height: 50),
                ),
          ),
        ),
        GestureDetector(
          onDoubleTap: () {
          },
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: CircleAvatar(
                radius: 25,
                    backgroundColor: AppColors.backgroundunselecte1,
                child: Image.asset(ImageAssets.google,width: 30,height: 30,)),
          ),
        ),
      ],
    );
  }
}
