import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_8/login/cubit/login_state.dart';
import 'package:test_8/login/data/model/user_model.dart';
import 'package:test_8/login/data/repoistories/login_repo.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo loginRepo=LoginRepo();
  LoginCubit():super(LoginIntial());


 Future<void> login(String email,String password)async{
  emit(LoginLoading());
    try {
      final model=UserModel(email: email, password: password);
      final user=  await loginRepo.login(model);
        emit(LoginSucess(user: user));
    } catch (e) {
        emit(LoginFailure(error: e.toString()))
;    }
  }
  // Forget
  Future<void> resetPassword(String email) async {
    try {
      await loginRepo.resetPassword(email);
    } catch (e) {
      emit(LoginFailure(error: e.toString()));
    }
  }

  void signInWithGoogle() async {
    emit(LoginLoading());
    try {
      final user = await loginRepo.signInWithGoogle(); 
      if (user != null) {
        final userModel = UserModel(
          uid: user.uid,
          email: user.email ?? '',
          password: '', 
          
        );
        emit(LoginSucess(user: userModel)); 
      } else {
        emit(LoginIntial()); 
      }
    } catch (e) {
      emit(LoginFailure(error: e.toString()));
    }
  }
}