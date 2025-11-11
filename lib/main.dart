import 'package:flutter/material.dart';
import 'package:untitled5/loginScreen/loginScreen.dart';
import 'package:untitled5/xogame/xo.dart';




void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      initialRoute: LoginScreen.routeName,
      routes: {
      LoginScreen.routeName:(context)=> LoginScreen(),
        xoGame.routeName:(context)=> xoGame(),

      },
       );
  }
}
