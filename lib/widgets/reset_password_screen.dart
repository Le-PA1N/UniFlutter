import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<StatefulWidget> createState() => _ResetPasswordScreenState();

}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>{

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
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
                    mainAxisAlignment: MainAxisAlignment.start,
                    spacing: 16,
                    children: [
                      Image.asset("assets/fast.png"),
                      Text("Reset password", style: TextStyle(fontSize: 25),),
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
                        child: FilledButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              try {
                                final response = await Dio().post(
                                  'https://laba13-lepain.requestcatcher.com/reset',
                                  data: {
                                    'email': _emailController.text,
                                  },
                                );

                                if (context.mounted) {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext ctx) {
                                      return const AlertDialog(
                                        title: Text("Успіх"),
                                        content: Text("Запит на скидання пароля надіслано!"),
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
                                        title: const Text("Помилка"),
                                        content: Text("Не вдалося надіслати: $e"),
                                      );
                                    },
                                  );
                                }
                              }
                            }
                          },
                          child: const Text("Reset password"),
                        )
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