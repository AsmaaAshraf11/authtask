// features/register/data/data_source/register_local_data_source.dart

import 'package:authtask/core/dio/api_service.dart';
import 'package:authtask/features/register/data/models/login_model.dart';
import 'package:authtask/features/register/domain/case_input/register_case_input.dart';

abstract class RegisterLocalDataSource {
  Future< LoginResult> fetchDataRegister(
      {required RegisterCaseInput registerCaseInput});
}

class RegisterLocalDataSourceImpl extends RegisterLocalDataSource {
  final ApiService apiService;
  
  RegisterLocalDataSourceImpl(this.apiService);

  @override
  Future<LoginResult>fetchDataRegister(
      {required RegisterCaseInput registerCaseInput}) async { 
      
    if(registerCaseInput.email!='test@gmail.com'){
      
      return LoginResult(message: 'register success', success: true);
    }
    else{
       return LoginResult(message: 'this email is already in use', success: false);
    }
 
   
  }
}
