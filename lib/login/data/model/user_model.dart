import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  final String? uid;
  final String email;
  final String password;
 

  UserModel({
    this.uid,
    required this.email, required this.password,
    
    });

  Map<String,String> toFirebase(){
    return {
      'email': email,
      'password':password
    };
  }

  factory UserModel.fromFirebase(User user){
    return UserModel(
      uid: user.uid,
      
      email: user.email??'', 
      password: '');
  }

}