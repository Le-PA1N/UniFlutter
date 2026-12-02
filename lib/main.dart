import 'package:flutter/material.dart';
import './widgets/sign_in_screen.dart';

void main(){
  runApp(const App());
}

class App extends StatelessWidget{
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Title',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.cyan, ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            side: BorderSide(
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8))
            )
          )
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            minimumSize: Size.fromHeight(50),
            backgroundColor: Colors.indigoAccent
          )
        ),
        inputDecorationTheme: InputDecorationThemeData(
          border: OutlineInputBorder(),
        )
      ),
      home: const SignInScreen(),
    );
  }
}