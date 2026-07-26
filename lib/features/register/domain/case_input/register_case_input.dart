// features/register/domain/case_input/register_case_input.dart
import 'package:intl_phone_field/phone_number.dart';

class RegisterCaseInput {
  String email;
  String password;
  String phoneNumber;
  RegisterCaseInput({required this.email,required this.password,required this.phoneNumber});
}