import 'package:test_8/signup/data/model/signup_model.dart';

abstract class SignupState {}

class SignupIntial extends SignupState{}

class SignupLOading extends SignupState{}

class SignupSucess extends SignupState{
    final SignupModel user;

  SignupSucess({required this.user});
    
}

class SignupFailure extends SignupState{
    final String error;

  SignupFailure({required this.error});
}