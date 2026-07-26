// features/register/presentation/manger/cubit/data_register_cubit.dart
import 'package:authtask/features/register/data/models/login_model.dart';
import 'package:authtask/features/register/domain/case_input/register_case_input.dart';
import 'package:authtask/features/register/domain/use_cases/fetchDataRegister_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'data_register_state.dart';

class DataRegisterCubit extends Cubit<DataRegisterState> {
  DataRegisterCubit(this.fetchdataRegisterUseCase) : super(DataRegisterInitial());
  static DataRegisterCubit get(context) => BlocProvider.of(context);

  final FetchdataRegisterUseCase fetchdataRegisterUseCase;
  Future<void> fetchDataRegister(
      {required RegisterCaseInput registerCaseInput}) async {
    emit(DataRegisLoading());

    var result = await fetchdataRegisterUseCase.call(registerCaseInput);

    result.fold((failure) {
      emit(DataRegisFailure(failure.errorMessage));
    }, (data) {
      if( data!.success) {
        emit(DataRegisSuccess(data));
      } else{
        emit(DataRegisFailure(data.message));
      }
    });
  }
}
