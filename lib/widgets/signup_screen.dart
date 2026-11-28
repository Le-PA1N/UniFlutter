import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget{
  const SignUpScreen({super.key});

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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 16,
                  children: [
                    Image.asset("assets/fast.png"),
                    Text("Sign up"),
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
      ),
    );
  }
}