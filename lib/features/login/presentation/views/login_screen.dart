// features/login/presentation/views/login_screen.dart

import 'package:authtask/core/extension/extensions.dart';
import 'package:authtask/core/helper_functions/route_navigation.dart';
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/app_fonts.dart';
import 'package:authtask/core/resources/app_routers.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:authtask/core/validations/validations.dart';
import 'package:authtask/features/common/defaultButton.dart';
import 'package:authtask/features/common/text_form_field.dart';
import 'package:authtask/features/component/TextAndTextButton.dart';
import 'package:authtask/features/component/custom_snackBar.dart';
import 'package:authtask/features/component/images_google_apple_fece.dart';
import 'package:authtask/features/component/text_condition_and_privacy.dart';
import 'package:authtask/features/component/text_divider.dart';
import 'package:authtask/features/login/domain/case_input/login_case_input.dart';
import 'package:authtask/features/login/presentation/manger/featured_datalogin_cubit/cubit/data_login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends HookWidget {
  LoginScreen({Key? key});

  var emailcontroller = TextEditingController();

  var passwordController = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final Remember = useState(false);
    final isobscureText = useState(true);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(0),
        child: AppBar(elevation: 0),
      ),
      body: BlocConsumer<DataLoginCubit, DataLoginState>(
        listener: (context, state) {
            if (state is DataLoginSuccess) {
           showMessageSnackBar(context, message: state.model.message,);
            //  pushRoute(
            //   context,
            //   Routes.homeScreen,
            // );
            }
               else if (state is DataLoginFailure){
           showMessageSnackBar(context, message: state.errMessage,bgColor: AppColors.error);
           
          }

            
         },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.only(top: 75, right: 31.5, left: 31.5),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      'أهلاً بعودتك',
                      style: getBoldStyle(
                        color: AppColors.primary,
                        fontSize: FontSize.s24.sp,
                      ),
                    ),
                  ),
                  10.h.heightSizedBox,
                  Text(
                    'يسعدنا عودتك، ونتطلع بشوق لمعرفة آخر أخبارك منذ آخر تسجيل دخول.',
                    style: getRegularStyle(
                      color: AppColors.textgray,
                      fontSize: FontSize.s14.sp,
                    ),
                  ),
                  20.h.heightSizedBox,
                  Form(
                    key: _formkey,
                    child: Column(
                      children: [
                        DefaultFormField(
                          controller: emailcontroller,
                          validator: validateEmail,
                          type: TextInputType.emailAddress,
                          hintText: 'البريد الإلكتروني',
                        ),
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
                      ],
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            activeColor: AppColors.primary,
                            value: Remember.value,
                            onChanged: (value) {
                              Remember.value = value!;
                            },
                          ),
                          Text(
                            'تذكرني',
                            style: getRegularStyle(color: AppColors.textgray2),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          TextButton(
                            onPressed: () {
                              pushRoute(context, Routes.forgetPasswordScreen);
                            },
                            child: Text(
                              'نسيت كلمة المرور؟',
                              style: getRegularStyle(color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  20.h.heightSizedBox,
                  defaultButton(
                    text: 'تسجيل دخول',
                    onPressed: () {
                      LoginCaseInput loginCaseInput=LoginCaseInput(email:emailcontroller.text.trim() , password:passwordController.text.trim());
                   //   if (_formkey.currentState!.validate()) {
                      DataLoginCubit .get(context).fetchDataLogin(loginCaseInput: loginCaseInput);
                   // }
                    },
                  ),
                  20.h.heightSizedBox,
                  TextDivider(),
                  20.h.heightSizedBox,
                  ImagesGoogleAppleFece(),
                  20.h.heightSizedBox,
                  TextConditionAndPrivacy(),
                  TextAndTextButton(
                    text1: 'هل لديك حساب؟ ',
                    text2: 'أنشاء حساب الآن.',
                    Route: Routes.registerScreen,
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
