// core/resources/theme_manager.dart
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/app_fonts.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

ThemeData lightTheme = ThemeData(
  primarySwatch: AppColors.primarySwatch,
  primaryColor: AppColors.primary,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      textStyle: getRegularStyle(
        color: AppColors.textColor,
        fontSize: FontSize.s22,
      ),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),
  scaffoldBackgroundColor: AppColors.background,
  appBarTheme: AppBarTheme(
    backgroundColor:  AppColors.background,
    surfaceTintColor: Colors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      // bottom bg color
      systemNavigationBarColor: Colors.white,
      // bottom text color  // make this light
      systemNavigationBarIconBrightness: Brightness.dark,
      // top bg color
      statusBarBrightness: Brightness.light,
      // top text color
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  ),

  
  fontFamily: FontConstants.tajawalFontFamily,
);
