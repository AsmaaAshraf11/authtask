// features/login/presentation/views/forget_password_screen.dart

import 'package:authtask/core/extension/extensions.dart';
import 'package:authtask/core/helper_functions/route_navigation.dart';
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/app_fonts.dart';
import 'package:authtask/core/resources/app_routers.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:authtask/features/common/defaultButton.dart';
import 'package:authtask/features/common/text_form_field.dart';
import 'package:authtask/features/component/custom_snackBar.dart';
import 'package:authtask/features/login/presentation/manger/fetch_email/fetch_email_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});
  var emailORphonController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(0),
        child: AppBar(elevation: 0),
      ),
      body: BlocConsumer<FetchEmailCubit, FetchEmailState>(
        listener: (context, state) {
             if (state is FetchEmailSuccess) {
       showMessageSnackBar(context, message: state.model.message);

             pushRoute(
              context,
              Routes.resetPasswordScreen,
            );
            }
               else if (state is FetchEmailFailure){
           showMessageSnackBar(context, message: state.errMessage,bgColor: AppColors.error);
          }        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.only(top: 75, right: 31.5, left: 31.5),
            child: SingleChildScrollView(
              
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      'نسيت كلمة المرور',
                      style: getBoldStyle(
                        color: AppColors.primary,
                        fontSize: FontSize.s24.sp,
                      ),
                    ),
                  ),
                  10.h.heightSizedBox,
                  Align(
                    alignment:Alignment.topRight ,
                    child: Text(
                      'في تطبيقنا نأخذ امن المعلومات الخاصه بك بجديه',
                      style: getRegularStyle(
                        color: AppColors.textgray,
                        fontSize: FontSize.s14.sp,
                      ),
                    ),
                  ),
                  20.h.heightSizedBox,
                  DefaultFormField(
                    controller: emailORphonController,
                    validator: null,
                    type: TextInputType.emailAddress,
                    hintText: 'رقم الهاتف او البريد الإلكتروني',
                  ),
                  SizedBox(height: context.screenHeight * .52),
                  defaultButton(
                    text: ' إعادة تعيين كلمة المرور',
                    onPressed: () {
                      FetchEmailCubit. get(context).fetchEmail(emailAddress:emailORphonController.text.trim() );
                      pushRoute(context, Routes.dataProfile);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
