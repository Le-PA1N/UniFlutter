import 'package:flutter/material.dart';
import 'package:laba06/widgets/reset_password_screen.dart';
import 'signup_screen.dart';


class SignInScreen extends StatelessWidget{
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Image.asset("assets/fast.png")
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
                          labelText: "Email",
                        ),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: "Password",
                        ),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    //SIGN UP
                    Expanded(
                      child: ElevatedButton(
                        style: ButtonStyle(
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(0),
                            )
                          ),
                          side: WidgetStateProperty.all(
                            BorderSide(width: 1, color: Colors.black38)
                          )
                        ),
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
                          onPressed: () => {
                            showDialog(
                                context: context,
                                builder: (BuildContext ctx){
                                  return const AlertDialog(
                                    title: Text("Message"),
                                    content: Text("Need to implement"),
                                  );
                                }
                            )
                          },
                          child: const Text("Login"),
                        ),
                      ),
                    ),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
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
      ),
    );
  }
}