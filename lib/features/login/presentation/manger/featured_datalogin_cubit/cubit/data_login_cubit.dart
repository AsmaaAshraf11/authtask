// features/login/presentation/manger/featured_datalogin_cubit/cubit/data_login_cubit.dart
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/case_input/login_case_input.dart';
import 'package:authtask/features/login/domain/use_cases/fetchDataLogin_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'data_login_state.dart';

class DataLoginCubit extends Cubit<DataLoginState> {
  DataLoginCubit(this.fetchdataloginUseCase) : super(DataLoginInitial());
  static DataLoginCubit get(context) => BlocProvider.of(context);

  final FetchdataloginUseCase fetchdataloginUseCase;
  Future<void> fetchDataLogin(
      {required LoginCaseInput loginCaseInput}) async {
    emit(DataLoginLoading());

    var result = await fetchdataloginUseCase.call(loginCaseInput);

    result.fold((failure) {
      emit(DataLoginFailure(failure.errorMessage));
    }, (data) {
      if( data.success) {
        emit(DataLoginSuccess(data));
      } else{
        emit(DataLoginFailure(data.message));
      }
    });
  }
}
