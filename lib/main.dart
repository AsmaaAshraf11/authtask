// main.dart
import 'package:authtask/core/bloc_observer/bloc_observer.dart';
import 'package:authtask/core/di/service_locator.dart';
import 'package:authtask/core/resources/app_routers.dart';
import 'package:authtask/core/resources/theme_manager.dart';
import 'package:authtask/features/login/data/repos/login_repo_impl.dart';
import 'package:authtask/features/login/domain/use_cases/fetchDataLogin_use_case.dart';
import 'package:authtask/features/login/domain/use_cases/fetchData_email_use_case.dart';
import 'package:authtask/features/login/presentation/manger/featured_datalogin_cubit/cubit/data_login_cubit.dart';
import 'package:authtask/features/login/presentation/manger/fetch_email/fetch_email_cubit.dart';
import 'package:authtask/features/login/presentation/views/login_screen.dart';
import 'package:authtask/features/register/data/repos/register_repo_impl.dart';
import 'package:authtask/features/register/domain/use_cases/fetchDataRegister_use_case.dart';
import 'package:authtask/features/register/presentation/manger/cubit/data_register_cubit.dart';
import 'package:authtask/features/register/presentation/views/register_screen.dart';
import 'package:authtask/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
          create: (_) => DataLoginCubit(
            FetchdataloginUseCase(getIt<LoginRepoImpl>()),
          ),
        ),
          BlocProvider(create:   (_) => DataRegisterCubit(
                        FetchdataRegisterUseCase(getIt<RegisterRepoImpl>()),
                      ),
                  child: RegisterScreen(),),
                    BlocProvider(
        create: (_) => FetchEmailCubit(
          FetchdataEmailUseCase(getIt<LoginRepoImpl>()),
        ),
      ),
        ],
        child: MaterialApp(
          title: 'Flutter Demo',
          locale: Locale('ar'),
          localizationsDelegates: [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          debugShowCheckedModeBanner: false,
           theme: lightTheme,
          home: LoginScreen(),
          onGenerateRoute: RouteGenerator.getRoute,
        ),
      ),
    );
  }
}
