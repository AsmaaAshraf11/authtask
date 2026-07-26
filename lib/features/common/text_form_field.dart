// features/common/text_form_field.dart
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/app_fonts.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

Widget DefaultFormField({
  required TextEditingController controller,
  TextInputType? type,
  required validator,
  onChange,
  onSubmit,
  onTap,
  bool? nonborder,
  bool isobscureText = false,
  bool isClickable = true,
  Widget? label,
  IconData? prefix,
  Widget? suffix,
  String? hintText,
  double? fonthintText,
  double? width,
  List<TextInputFormatter>? inputFormatter,
  //Function? suffixprees,
}) =>
    Container(
      margin: EdgeInsets.symmetric(vertical: 7),
     // height: 52.h,
      width: width,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        obscureText: isobscureText,
        onFieldSubmitted: onSubmit,
        onChanged: onChange,
        onTap: onTap,
        textAlign: TextAlign.start,
        enabled: isClickable,
        validator: validator,
        inputFormatters: inputFormatter,
        decoration: InputDecoration(
     // isDense: true,
//errorStyle: TextStyle(fontSize: 13, height: 0.5),
          contentPadding: EdgeInsets.symmetric(
        vertical:  15.h,
       horizontal:  15,
        
      ),
            label: label,
            labelStyle:
               getMediumStyle(color:  AppColors.black,fontSize:FontSize.s15.sp,),
            hintText: hintText,
            hintStyle:getMediumStyle(color:  AppColors.inputHint,fontSize: fonthintText ?? FontSize.s14.sp,) ,
            
           // prefixIcon: Icon(Prefix, color: AppColors.primary),
            suffixIcon: suffix,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: AppColors.primary,
                width: 2,
              ),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(11)),
            enabledBorder: OutlineInputBorder(
              borderSide:
                  // BorderSide.none,
                  BorderSide(
                width: 2,
                color: AppColors.textgray3,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            //filled: true,
            //fillColor: AppColors.backgroundform,
      ),
    ),
    );


    Widget PhoneField({required TextEditingController Controller, required validator, required String labelText,onChanged}){
      return  IntlPhoneField(
        controller: Controller,
        languageCode:'ar',
        validator:validator ,

          decoration: InputDecoration(
            
            labelText: labelText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
             focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(
                  color: AppColors.primary,
                  width: 2,
                ),
              ),
               enabledBorder: OutlineInputBorder(
                borderSide:
                    // BorderSide.none,
                    BorderSide(
                  width: 2,
                  color: AppColors.textgray3,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
          ),
          
          initialCountryCode: 'EG', 
          // onChanged: (phone) {
          // },
        );
    }
