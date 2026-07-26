// features/login/presentation/manger/fetch_email/fetch_email_cubit.dart
import 'package:authtask/features/login/data/models/login_model.dart';
import 'package:authtask/features/login/domain/use_cases/fetchData_email_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'fetch_email_state.dart';

class FetchEmailCubit extends Cubit<FetchEmailState> {
  FetchEmailCubit(this.fetchdataEmailUseCase) : super(FetchEmailInitial());
  static FetchEmailCubit get(context) => BlocProvider.of(context);

 final FetchdataEmailUseCase fetchdataEmailUseCase;

 Future<void> fetchEmail(
      {required String emailAddress}) async {
    emit(FetchEmailLoading());

    var result = await fetchdataEmailUseCase.call(emailAddress);

    result.fold((failure) {
      emit(FetchEmailFailure(failure.errorMessage));
    }, (data) {
      if( data.success) {
        emit(FetchEmailSuccess(data));
      } else{
        emit(FetchEmailFailure(data.message));
      }
    });
  }
}
