// core/di/service_locator.dart
import 'package:authtask/core/dio/api_service.dart';
import 'package:authtask/core/shared_preferences/app_prefs.dart';
import 'package:authtask/features/login/data/data_source/login_local_data_source.dart';
import 'package:authtask/features/login/data/repos/login_repo_impl.dart';
import 'package:authtask/features/register/data/data_source/register_local_data_source.dart';
import 'package:authtask/features/register/data/repos/register_repo_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  _registerDio();
  _registerApiService();
  await _registerSharedPreferences();
  _registerAppPreferences();
  _registerRepositories();
}

void _registerDio() {
  getIt.registerSingleton<Dio>(Dio());
}

void _registerApiService() {
  getIt.registerSingleton<ApiService>(
    ApiService(getIt.get<Dio>()),
  );
}

Future<void> _registerSharedPreferences() async {
  final sharedPrefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPrefs);
}

void _registerAppPreferences() {
  getIt.registerSingleton<AppPreferences>(
    AppPreferences(getIt.get<SharedPreferences>()),
  );
}

void _registerRepositories() {
  final apiService = getIt.get<ApiService>();
  getIt.registerSingleton<LoginRepoImpl>(
   LoginRepoImpl(
     loginLocalDataSource: LoginLocalDataSourceImpl(apiService)
    ),
  );



   getIt.registerSingleton<RegisterRepoImpl>(
    RegisterRepoImpl(
      registerLocalDataSource: RegisterLocalDataSourceImpl(apiService)
    ),
  );

  

  
 

  
  // getIt
  //   // main tab
  //   ..registerSingleton<MainTabRepoImpl>(
  //     MainTabRepoImpl(
  //       mainTabRemoteDataSource: MainTabRemoteDataSourceImpl(apiService),
  //     ),
  //   )
    // Category Stores
    // ..registerSingleton<CategoryStoresRepoImpl>(
    //   CategoryStoresRepoImpl(
    //     categoryStoresRemoteDataSource:
    //         CategoryStoresRemoteDataSourceImpl(apiService),
    //   ),
    // )

}
