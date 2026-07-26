// features/register/presentation/views/register_screen.dart
import 'package:authtask/core/di/service_locator.dart';
import 'package:authtask/core/extension/extensions.dart';
import 'package:authtask/core/helper_functions/route_navigation.dart';
import 'package:authtask/core/resources/app_colors.dart';
import 'package:authtask/core/resources/app_fonts.dart';
import 'package:authtask/core/resources/app_routers.dart';
import 'package:authtask/core/resources/text_styles_manager.dart';
import 'package:authtask/core/shared_preferences/app_prefs.dart';
import 'package:authtask/core/validations/validations.dart';
import 'package:authtask/features/common/defaultButton.dart';
import 'package:authtask/features/common/text_form_field.dart';
import 'package:authtask/features/component/TextAndTextButton.dart';
import 'package:authtask/features/component/images_google_apple_fece.dart';
import 'package:authtask/features/component/text_condition_and_privacy.dart';
import 'package:authtask/features/component/text_divider.dart';
import 'package:authtask/features/register/domain/case_input/register_case_input.dart';
import 'package:authtask/features/register/presentation/manger/cubit/data_register_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterScreen extends HookWidget {
  RegisterScreen({super.key});
  var emailcontroller = TextEditingController();

  var passwordController = TextEditingController();
  var numberController = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final isobscureText = useState(true);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(0),
        child: AppBar(elevation: 0),
      ),
      body: BlocConsumer<DataRegisterCubit, DataRegisterState>(
        listener: (context, state) {
          if (state is DataRegisSuccess) {
            AppPreferences appPreferences = getIt.get<AppPreferences>();

            appPreferences.setIsLogged();
            // appPreferences.setAuthToken('testToken');

            pushRoute(context, Routes.homeScreen);
          } else if (state is DataRegisFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("${state.errMessage}"),
                backgroundColor: Colors.redAccent,
                duration: Duration(seconds: 2),
              ),
            );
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
                      'أنشاء حساب',
                      style: getBoldStyle(
                        color: AppColors.primary,
                        fontSize: FontSize.s24.sp,
                      ),
                    ),
                  ),
                  10.h.heightSizedBox,
                  Text(
                    'سجل الآن وابدأ باستكشاف كل ما يقدمه تطبيقنا. يسعدنا انضمامك إلى مجتمعنا!',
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
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: Container(
                            child: PhoneField(
                              Controller: numberController,
                              labelText: 'رقم الهاتف',
                              validator: (valu) {
                                if (valu == null || valu.isEmpty) {
                                  return 'ادخل رقم الهاتف';
                                }
                                if (valu.length < 11) {
                                  return 'الرقم غير صالح';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  10.h.heightSizedBox,
                  defaultButton(
                    text: 'أنشاء حساب',
                    onPressed: () {
                      RegisterCaseInput registerCaseInput = RegisterCaseInput(
                        email: emailcontroller.text.trim(),
                        password: passwordController.text.trim(),
                        phoneNumber: numberController.text.trim(),
                      );
                      DataRegisterCubit.get(
                        context,
                      ).fetchDataRegister(registerCaseInput: registerCaseInput);
                      //if (_formkey.currentState!.validate()) {}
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
                    text2: '  تسجيل دخول.',
                    Route: Routes.loginScreen,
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
