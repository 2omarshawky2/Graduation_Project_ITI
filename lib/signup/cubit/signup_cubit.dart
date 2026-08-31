import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_8/signup/cubit/signup_state.dart';
import 'package:test_8/signup/data/model/signup_model.dart';
import 'package:test_8/signup/data/repo/signup_repo.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupRepo _repo = SignupRepo();
  SignupCubit() : super(SignupIntial());

  Future<void> signUp(String name, String email, String password, String phone, String address) async {
    emit(SignupLOading());
    try {
      final model = SignupModel(
        name: name,
        email: email,
        password: password,
        phone: phone,
        address: address,
      );
      final user = await _repo.signUp(model);
      emit(SignupSucess(user: user));
      
    } catch (e) {
      emit(SignupFailure(error: e.toString()));
    }
  }
}