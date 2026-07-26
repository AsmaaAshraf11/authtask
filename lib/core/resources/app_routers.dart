// core/resources/app_routers.dart
import 'package:authtask/core/di/service_locator.dart';
import 'package:authtask/features/register/data/repos/register_repo_impl.dart';
import 'package:authtask/features/register/domain/use_cases/fetchDataRegister_use_case.dart';
import 'package:authtask/features/register/presentation/manger/cubit/data_register_cubit.dart';
import 'package:authtask/features/register/presentation/views/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Routes {
  static const String homeScreen = "/homeScreen";
  static const String loginScreen = "login_view";
  static const String registerScreen = "RegisterScreen";
  static const String forgetPasswordScreen = "ForgetPasswordScreen";
  static const String dataProfile = "DataProfile";
 
  static const String resetPasswordScreen = "ResetPasswordScreen";
  
  static const String termsAndConditionsScreen = "TermsAndConditionsScreen";

}

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      
      
      case Routes.registerScreen:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
                create:
                    (_) => DataRegisterCubit(
                      FetchdataRegisterUseCase(getIt<RegisterRepoImpl>()),
                    ),
                child: RegisterScreen(),
              ),
        );
     
      
    
      default:
        return _buildUndefinedRoute();
    }
  }

  static Route<dynamic> _buildUndefinedRoute() {
    return MaterialPageRoute(
      builder:
          (_) => Scaffold(
            appBar: AppBar(title: const Text('No route')),
            body: const Center(child: Text('No route')),
          ),
    );
  }
}
