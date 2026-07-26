// features/login/data/data_source/login_local_data_source.dart

import 'package:authtask/core/di/service_locator.dart';
import 'package:authtask/core/dio/api_service.dart';
import 'package:authtask/core/shared_preferences/app_prefs.dart';
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/case_input/login_case_input.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

abstract class LoginLocalDataSource {
  Future< LoginResult> fetchDataLogin( {required LoginCaseInput loginCaseInput});
  
       Future<LoginResult>fetchDataEmail({required String emailAddress}) ;


       Future<LoginResult>fetchNewPassword({required String newPassword});
}

class LoginLocalDataSourceImpl extends LoginLocalDataSource {
  final ApiService apiService;

  LoginLocalDataSourceImpl(this.apiService);

  @override
  Future<LoginResult>fetchDataLogin(
      {required LoginCaseInput loginCaseInput}) async { 
    
      
    if(loginCaseInput.email=='test@gmail.com'&&loginCaseInput.password=='123456'){
       AppPreferences appPreferences = getIt.get<AppPreferences>();

            appPreferences.setIsLogged();
      
      return LoginResult(message: 'تم تسجيل الدخول بنجاح', success: true);
    }
    else{
       return LoginResult(message: 'خطأ في تسجيل الدخول', success: false);
    }
   
  }

   Future<LoginResult>fetchDataEmail(
      {required String emailAddress}) async { 
     
        if(emailAddress=='test@gmail.com'){
          return LoginResult(message: 'سوف يتم ارسال الكود', success: true);
        }
        else{
       return LoginResult(message: 'خطأ في البريد الالكتروني', success: false);
    }

      }
     
      Future<LoginResult>fetchNewPassword(
      {required String newPassword}) async { 
      
        if(newPassword.length < 6){
          return LoginResult(message: "كلمه المرور 6 ارقام او اكثر", success: false);
        }
        else{
       
       return LoginResult(message: 'تم بنجاح', success: true);
    }

      }
}
