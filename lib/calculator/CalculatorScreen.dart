import 'package:flutter/material.dart';

import 'bottomStyle.dart';

class Calculatorscreen extends StatefulWidget {
  const Calculatorscreen({super.key});

  @override
  State<Calculatorscreen> createState() => _CalculatorscreenState();
}

class _CalculatorscreenState extends State<Calculatorscreen> {
  String displayResulet = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "Calculator",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              child: Text(
                displayResulet,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w200),
              ),
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Bottomstyle(label: "7", OnClick: onBootomCliked),
                Bottomstyle(label: "8", OnClick: onBootomCliked),
                Bottomstyle(label: "9", OnClick: onBootomCliked),
                Bottomstyle(label: "/", OnClick: onOperationCliked),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Bottomstyle(label: "4", OnClick: onBootomCliked),
                Bottomstyle(label: "5", OnClick: onBootomCliked),
                Bottomstyle(label: "6", OnClick: onBootomCliked),
                Bottomstyle(label: "*", OnClick: onOperationCliked),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Bottomstyle(label: "1", OnClick: onBootomCliked),
                Bottomstyle(label: "2", OnClick: onBootomCliked),
                Bottomstyle(label: "3", OnClick: onBootomCliked),
                Bottomstyle(label: "-", OnClick: onOperationCliked),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Bottomstyle(label: "0", OnClick: onBootomCliked),
                Bottomstyle(label: ".", OnClick: onBootomCliked),
                Bottomstyle(label: "=", OnClick: onEqualClicked),
                Bottomstyle(label: "+", OnClick: onOperationCliked),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String lhs = "";
  String rhs = "";
  String op = "";
  onBootomCliked(number) {
    if(op.isEmpty){
      displayResulet="";
    }
    displayResulet += number;
    setState(() {});
  }

  String calculateResulet(String lhs, String rhs, String op) {
    double Rhs = double.parse(rhs);
    double Lhs = double.parse(lhs);

    if (op == "+") {
      double res = Rhs + Lhs;
      return res.toString();
    } else if (op == "-") {
      double res = Lhs -Rhs;
      return res.toString();
    } else if (op == "*") {
      double res = Rhs * Lhs;
      return res.toString();
    } else if (op == "/") {
      double res = Rhs / Lhs;
      return res.toString();
    } else {
      return "";
    }
  }
  onEqualClicked(equaloperator){
    String finalResult=calculateResulet(lhs, displayResulet, op);
    displayResulet=finalResult;
    lhs="";
    op="";
    setState(() {

    });
  }

  // lhs , rhs op
  onOperationCliked(operation) {
    if (lhs.isEmpty) {
      lhs += displayResulet;
    } else {
      lhs = calculateResulet(lhs, displayResulet, op);
    }
    op = operation;
    displayResulet = "";
    setState(() {

    });
  }
}
