// features/login/presentation/views/reset_password_screen.dart

import 'package:authtask/core/extension/extensions.dart';
import 'package:authtask/core/helper_functions/route_navigation.dart';
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/app_fonts.dart';
import 'package:authtask/core/resources/app_routers.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:authtask/core/validations/validations.dart';
import 'package:authtask/features/common/defaultButton.dart';
import 'package:authtask/features/common/text_form_field.dart';
import 'package:authtask/features/component/custom_snackBar.dart';
import 'package:authtask/features/login/presentation/manger/reset_password_cubit/reset_password_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetPasswordScreen extends HookWidget {
  ResetPasswordScreen({super.key});
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final isobscureText = useState(true);
    final isobscureText2 = useState(true);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(0),
        child: AppBar(elevation: 0),
      ),
      body: BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
        listener: (context, state) {
            if (state is ResetPasswordSuccess) {
           showMessageSnackBar(context, message: state.model.message);
                pushRoute(context, Routes.loginScreen);
              } else if (state is ResetPasswordFailure) {
                 showMessageSnackBar(context, message: state.errMessage,bgColor: AppColors.error);
              }   
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.only(top: 75, right: 31.5, left: 31.5),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      ' إعادة تعيين كلمة المرور',
                      style: getBoldStyle(
                        color: AppColors.primary,
                        fontSize: FontSize.s24.sp,
                      ),
                    ),
                  ),
                  40.h.heightSizedBox,

                  Form(
                    key: _formkey,
                    child: Column(
                      children: [
                        DefaultFormField(
                          controller: passwordController,
                          validator: validatePassword,
                          hintText: ' كلمة المرور',
                          isobscureText: isobscureText.value,
                          suffix: IconButton(
                            onPressed: () {
                              isobscureText.value = !isobscureText.value;
                            },
                            icon: Icon(
                              color: AppColors.textgray2,
                              isobscureText.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                        DefaultFormField(
                          controller: confirmPasswordController,
                          validator: (val) {
                            if ((passwordController.text !=
                                confirmPasswordController.text)) {
                              return "ليس متطابق";
                            }
                            return null;
                          },
                          hintText: '  تاكيد كلمة المرور',
                          isobscureText: isobscureText2.value,
                          suffix: IconButton(
                            onPressed: () {
                              isobscureText2.value = !isobscureText2.value;
                            },
                            icon: Icon(
                              color: AppColors.textgray2,
                              isobscureText2.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  200.h.heightSizedBox,
                  defaultButton(
                    text: 'إرسال',
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        ResetPasswordCubit. get(context).resetPassword(newPassword: confirmPasswordController.text);
                      }
                      // pushRoute( context,Routes.loginScreen,);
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
