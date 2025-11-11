import 'package:flutter/material.dart';
import 'package:untitled5/loginScreen/dataClass.dart';

import '../xogame/xo.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = "LoginScreen";
  LoginScreen({super.key});
  String player1 = "";
  TextEditingController controller1 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.account_circle),
        backgroundColor: Colors.blue,
        title: Text("LoginScreen", style: TextStyle(fontSize: 30)),
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              labelText: "Player1",
              hintText: "Player1",
              prefixIcon: Icon(Icons.email),
              suffixIcon: Icon(Icons.remove_red_eye),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide: BorderSide(color: Colors.red),
              ),

            ),
            keyboardType: TextInputType.emailAddress,
            obscureText: true,
            onChanged: (val) {
              player1 = val;
            },
          ),
          SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              labelText: "Player2",
              hintText: "Player2",
              prefixIcon: Icon(Icons.password),
              suffixIcon: Icon(Icons.remove_red_eye),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            controller: controller1,
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                xoGame.routeName,
                arguments: playerModel(player1, controller1.text),
              );
              print(player1);
              print(controller1.text);
            },
            child: Text("Lets play"),
          ),
        ],
      ),
    );
  }
}
