import 'package:firebase_auth/firebase_auth.dart';

class SignupModel {
  final String? uid;
  final String name; 
  final String email;
  final String password;
  final String phone; 
  final String address; 

  SignupModel({
    this.uid,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.address,
  });

  Map<String, dynamic> toFirebase() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
    };
  }

  factory SignupModel.fromFirebase(User user) {
    return SignupModel(
      uid: user.uid,
      name: '', 
      email: user.email ?? '',
      password: '',
      phone: '',
      address: '',
    );
  }
}