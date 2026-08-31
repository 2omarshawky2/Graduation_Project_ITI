import 'package:test_8/login/data/model/user_model.dart';

abstract class LoginState {}

class LoginIntial extends LoginState{}


class LoginLoading extends LoginState{}

class LoginSucess extends LoginState{
  final UserModel user;

  LoginSucess({required this.user});
}


class LoginFailure extends LoginState{
  final String error;

  LoginFailure({required this.error});
}