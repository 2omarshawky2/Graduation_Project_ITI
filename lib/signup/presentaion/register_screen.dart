import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_8/login/presentaion/login_screen.dart';
import 'package:test_8/signup/cubit/signup_cubit.dart';
import 'package:test_8/signup/cubit/signup_state.dart';
import 'package:test_8/widgets/custom_button.dart';
import 'package:test_8/widgets/custom_text_form_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<RegisterScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController password2 = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController address = TextEditingController();
  bool isPasswordShown = false;
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    password2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupCubit(),
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 246, 255, 242),

        body: BlocConsumer<SignupCubit, SignupState>(
          listener: (context, state) {
            if (state is SignupFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.red,
                  content: Text(state.error),
                ),
              );
            } else if (state is SignupSucess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.green,
                  content: Text('Account Created ${state.user.email}'),
                ),
              );
              // Navigator.pushReplacement(...)
            }
          },
          builder: (context, state) {
            if (state is SignupLOading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Color.fromARGB(255, 1, 99, 68),
                ),
              );
            }

            return Center(
              child: Form(
                key: formkey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 16.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(
                        Icons.format_align_justify,
                        color: Color.fromARGB(255, 1, 99, 68),
                        size: 80,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Register a new account",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),


                      CustomTextFormField(
                        hintText: 'Full Name',
                        prefixicon: const Icon(Icons.person),
                        keyboardTybe: TextInputType.text,
                        controller: name,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Name';
                          }
                          if (value.length < 4) {
                            return 'Enter your full name';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomTextFormField(
                        hintText: 'Email',
                        prefixicon: const Icon(Icons.email_outlined),
                        keyboardTybe: TextInputType.emailAddress,
                        controller: email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          final bool emailValid = RegExp(
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value);
                          if (!emailValid) {
                            return 'Invalid Email try another one';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomTextFormField(
                        hintText: 'Phone',
                        prefixicon: const Icon(Icons.phone),
                        keyboardTybe: TextInputType.phone,
                        controller: phone,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Phone Number';
                          }
                          if (value.length < 11) {
                            return 'Invalid Phone Number try another one';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomTextFormField(
                        hintText: 'Address',
                        prefixicon: const Icon(Icons.location_on_outlined),
                        keyboardTybe: TextInputType.text,
                        controller: address,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Address';
                          }
                          if (value.length < 4) {
                            return 'Invalid Address try another one';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomTextFormField(
                        hintText: 'Password',
                        prefixicon: const Icon(Icons.lock_outline),
                        keyboardTybe: TextInputType.visiblePassword,
                        controller: password,
                        isPasswordShown: !isPasswordShown,
                        sufixicon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordShown = !isPasswordShown;
                            });
                          },
                          icon: Icon(
                            isPasswordShown
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter password';
                          }
                          if (value.length < 6) {
                            return 'Password must be 6 character at least';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomTextFormField(
                        hintText: 'Confirm password',
                        prefixicon: const Icon(Icons.lock_outline),
                        keyboardTybe: TextInputType.visiblePassword,
                        controller: password2,
                        isPasswordShown: !isPasswordShown,
                        sufixicon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordShown = !isPasswordShown;
                            });
                          },
                          icon: Icon(
                            isPasswordShown
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter password';
                          }
                          if (value != password.text) {
                            return 'Password does not match';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomButton(
                        text: 'Submit',
                        onPressed: () {
                          if (formkey.currentState!.validate()) {
                            context.read<SignupCubit>().signUp(
                              name.text.trim(),
                              email.text.trim(),
                              password.text, 
                              phone.text.trim(),
                              address.text.trim(),
                            );
                          }
                        },
                      ),

                      const SizedBox(height: 5),

                      CustomButton(
                        text: 'Login',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                          //  Navigator.push(context,ro )
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
