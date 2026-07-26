// features/login/presentation/manger/reset_password_cubit/reset_password_cubit.dart
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/use_cases/fetch_reset_password_use_case%20.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this.fetchResetPasswordUseCase) : super(ResetPasswordInitial());
   static ResetPasswordCubit get(context) => BlocProvider.of(context);

  final FetchResetPasswordUseCase fetchResetPasswordUseCase;
  Future<void> resetPassword(
      {required String newPassword}) async {
    emit(ResetPasswordLoading());

    var result = await fetchResetPasswordUseCase.call(newPassword);

    result.fold((failure) {
      emit(ResetPasswordFailure(failure.errorMessage));
    }, (data) {
      if( data.success) {
        emit(ResetPasswordSuccess(data));
      } else{
        emit(ResetPasswordFailure(data.message));
      }
    });
  }
}
