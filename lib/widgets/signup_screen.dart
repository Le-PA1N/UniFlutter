import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>{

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
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 16,
                    children: [
                      Image.asset("assets/fast.png"),
                      Text("Sign up", style: TextStyle(fontSize: 25),),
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
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: "Name",
                          ),
                        ),
                      )
                    ],
                  ),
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
                            if(_formKey.currentState!.validate()){
                              showDialog(
                                  context: context,
                                  builder: (BuildContext ctx){
                                    return const AlertDialog(
                                      title: Text("Message"),
                                      content: Text("Need to implement"),
                                    );
                                  }
                              )
                            }
                          },
                          child: Text("Sign Up"),
                        ),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => {
                            Navigator.pop(context)
                          },
                          child: Text("Back"),
                        ),
                      )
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