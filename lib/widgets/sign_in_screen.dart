import 'package:flutter/material.dart';
import 'package:laba06/widgets/reset_password_screen.dart';
import 'signup_screen.dart';
import 'package:dio/dio.dart';


class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen>{
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: <Widget>[
              Center(
                  child: Column(
                    children: [
                      Image.asset("assets/fast.png")
                    ],
                  )
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16.0,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: "Email",
                          ),
                          validator: (value) {
                            if(value == null){
                              return "Email";
                            }
                            if (!value.contains("@") || !value.contains(".")){
                              return "Неправильний формат";
                            }
                            return null;
                          },
                        ),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _passwordController,
                          decoration: InputDecoration(
                            labelText: "Password",
                          ),
                          validator: (value) {
                            if (value == null){
                              return "Password";
                            }
                            if (value.length < 7){
                              return "Пароль замалий: <7";
                            }
                            return null;
                          },
                        ),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      //SIGN UP
                      Expanded(
                        child: FilledButton(
                          onPressed: () => {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const SignUpScreen()
                                )
                            )
                          },
                          child: Text("Sign Up"),
                        ),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    spacing: 20,
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal,
                                foregroundColor: Colors.white
                            ),
                            onPressed: () async {
                              if (_formKey.currentState!.validate()){
                                try {
                                  final response = await Dio().post(
                                    'https://laba13-lepain.requestcatcher.com/login',
                                    data: {
                                      'email': _emailController.text,
                                      'password': _passwordController.text,
                                    },
                                  );
                                  if (context.mounted) {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext ctx) {
                                        return AlertDialog(
                                          title: const Text("Success"),
                                          content: Text("Статус відповіді: ${response.statusCode}"),
                                        );
                                      },
                                    );
                                  }
                                } catch (e) {
                                  if (context.mounted) {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext ctx) {
                                        return AlertDialog(
                                          title: const Text("Error"),
                                          content: Text("Помилка відправки: $e"),
                                        );
                                      },
                                    );
                                  }
                                }
                              }
                            },
                            child: const Text("Login"),
                          ),
                        ),
                      ),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.redAccent,
                                  foregroundColor: Colors.white
                              ),
                              onPressed: () => {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const ResetPasswordScreen()
                                    )
                                )
                              },
                              child: const Text("Reset Password")),
                        ),
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
        )
      ),
    );
  }
}