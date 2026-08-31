import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_8/home/presentation/products_screen.dart';
import 'package:test_8/login/cubit/login_cubit.dart';
import 'package:test_8/login/cubit/login_state.dart';
import 'package:test_8/signup/presentaion/register_screen.dart';
import 'package:test_8/widgets/custom_button.dart';
import 'package:test_8/widgets/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  bool isPasswordShown = false;
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 246, 255, 242),
        body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.red,
                  content: Text(state.error),
                ),
              );
            } else if (state is LoginSucess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.green,
                  content: Text('Welcome back ${state.user.email}'),
                ),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => productsScreen()),
              );
            }
          },
          builder: (context, state) {
            if (state is LoginLoading) {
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
                        Icons.login,
                        color: Color.fromARGB(255, 1, 99, 68),
                        size: 80,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Welcome Back!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),

                      CustomTextFormField(
                        hintText: 'Email',
                        prefixicon: const Icon(Icons.email_outlined),
                        keyboardTybe: TextInputType.emailAddress,
                        controller: email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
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
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),

                      CustomButton(
                        text: 'Login',
                        onPressed: () {
                          if (formkey.currentState!.validate()) {
                            context.read<LoginCubit>().login(
                              email.text,
                              password.text,
                            );
                          }
                        },
                      ),

                      const SizedBox(height: 5),
                   
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.read<LoginCubit>().signInWithGoogle();
                          },
                          icon: Image.network(
                            'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/120px-Google_%22G%22_logo.svg.png',
                            height: 24,
                          ),
                          label: const Text(
                            'Sign in with Google',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color.fromARGB(255, 246, 255, 242),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                              side: const BorderSide(color: Color.fromARGB(255, 226, 226, 226))
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 5),

                      CustomButton(
                        text: 'Create a new account',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ),
                          );
                        },
                      ),

                      TextButton(
                        onPressed: () {
                          final resetEmailController = TextEditingController();
                          showDialog(
                            context: context,
                            builder: (dialogContext) {
                              return AlertDialog(
                                title: const Text('Reset Password'),
                                content: TextField(
                                  controller: resetEmailController,
                                  decoration: const InputDecoration(
                                    hintText: "Enter your email",
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      context.read<LoginCubit>().resetPassword(
                                        resetEmailController.text,
                                      );
                                      Navigator.pop(dialogContext);
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          backgroundColor: Colors.green,
                                          content: Text(
                                            'Check your email to reset Password',
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text('Reset'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: const Text("Forgot Password?"),
                      ),

                      const SizedBox(height: 10),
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
