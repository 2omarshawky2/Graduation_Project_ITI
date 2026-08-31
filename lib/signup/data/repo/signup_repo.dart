import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:test_8/signup/data/model/signup_model.dart';

class SignupRepo {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<SignupModel> signUp(SignupModel model) async {
    try {
      final creditional = await _firebaseAuth.createUserWithEmailAndPassword(
        email: model.email,
        password: model.password,
      );
      final user = creditional.user!;
      await user.sendEmailVerification();
      
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'name': model.name,
        'email': user.email,
        'phone': model.phone,
        'address': model.address,
      });
      
      return SignupModel.fromFirebase(creditional.user!);
    } on FirebaseAuthException catch (error) {
      throw Exception(error.message ?? 'Failed To Signup');
    }
  }
}