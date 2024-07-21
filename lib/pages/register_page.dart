// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../auth_bloc/login_page/auth_bloc.dart';
import '../auth_bloc/login_page/auth_event.dart';
import '../auth_bloc/login_page/auth_state.dart';
import '../widgets/my_button.dart';
import '../widgets/my_text_field.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? onTap;
  const RegisterPage({super.key,required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}
final confirmPasswordController = TextEditingController();
final emailController = TextEditingController();
final passwordController = TextEditingController();

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
           children: [
            Container(
              child:  BlocListener<AuthBloc, AuthState>(
                child: const SizedBox.shrink(),
                      listener: (context, state) {
                        if(state is ConfirmPasswordError){
                          showDialog(
                            context: context,
                            builder: (context) => const AlertDialog(
                              title: Text("Password don't match"),
                            ),
                          );
                        }
                        else if(state is ErrorState){
                          showDialog(
                            context: context,
                            builder: (context) => const AlertDialog(
                              title: Text("account not created"),
                            ),
                          );
                        }
                      },
                    ),
            ),
            Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                   
                    MyTextField(
                      hintText: 'Email',
                      obscureText: false,
                      controller: emailController,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    MyTextField(
                      hintText: "Password",
                      obscureText: true,
                      controller: passwordController,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    MyTextField(
                      hintText: "Confirm Password",
                      obscureText: true,
                      controller: confirmPasswordController,
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    MyButton(
                      text: "Sign up",
                      onTap: (){
                        setState(() {///emitting SignUpEvent
                          BlocProvider.of<AuthBloc>(context).add(SignUpEvent(
                              email: emailController.text, password: passwordController.text, confrimPassword: confirmPasswordController.text));
                        });
                      },
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: widget.onTap,///user will be redirected to HomePage
                          child: const Text(
                            "Login here!",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
           ],
        ),
      ),
    );
  }
}
