import 'package:flutter/material.dart';
import 'package:untitled5/loginScreen/dataClass.dart';

import 'buttom_styel.dart';

class xoGame extends StatefulWidget {
  static const String routeName="xoGame";
  xoGame({super.key});


  @override
  State<xoGame> createState() => _xoGameState();
}

class _xoGameState extends State<xoGame> {
  int Score1 = 0;

  int Score2 = 0;
  int counter = 1;
  List<String>bordState = [
    "", "", "",
    "", "", "",
    "", "", "",
  ];

  @override
  Widget build(BuildContext context) {
    playerModel model=ModalRoute.of(context)!.settings.arguments as playerModel;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "xo Game",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w400),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(model.player1, style: TextStyle(fontSize: 25)),

                    Text("$Score1 ", style: TextStyle(fontSize: 25)),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [
                    Text(model.player2, style: TextStyle(fontSize: 25)),
                    Text("$Score2 ", style: TextStyle(fontSize: 25)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ButtomStyel(
                  label: bordState[0], onClicked: onButtomCliked, index: 0,),
                ButtomStyel(
                  label: bordState[1], onClicked: onButtomCliked, index: 1,),
                ButtomStyel(
                  label: bordState[2], onClicked: onButtomCliked, index: 2,),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ButtomStyel(
                  label: bordState[3], onClicked: onButtomCliked, index: 3,),
                ButtomStyel(
                  label: bordState[4], onClicked: onButtomCliked, index: 4,),
                ButtomStyel(
                  label: bordState[5], onClicked: onButtomCliked, index: 5,),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ButtomStyel(
                  label: bordState[6], onClicked: onButtomCliked, index: 6,),
                ButtomStyel(
                  label: bordState[7], onClicked: onButtomCliked, index: 7,),
                ButtomStyel(
                  label: bordState[8], onClicked: onButtomCliked, index: 8,),
              ],
            ),
          ),
        ],
      ),
    );
  }

  onButtomCliked(index) {
    if (bordState[index].isNotEmpty) {
      return;
    }
    if (counter.isOdd) {
      bordState[index] = "x";
      bool win=checkWin("x");
      if(win){
        Score1+=10;
        resetBoard();
      }
    } else {
      bordState[index] = "o";
      bool win=checkWin("o");
      if(win){
        Score2+=10;
        resetBoard();
      }
    }

    counter++;
    if(counter==9){
      resetBoard();
    }
    setState(() {

    });
  }
  resetBoard(){
    bordState=[
      "", "", "",
      "", "", "",
      "", "", "",
    ];
    counter=0;
  }

  bool checkWin(String symbol) {
    for (int i = 0; i < 9; i += 3) {
      if (symbol == bordState[i] && symbol == bordState[i + 1] &&
          symbol == bordState[i + 2]) {
        return true;
      }
    }
    for (int i = 0; i < 3; i++) {
      if (symbol == bordState[i] && symbol == bordState[i + 3] &&
          symbol == bordState[i + 6]) {
        return true;
      }
    }
    if (symbol == bordState[0] && symbol == bordState[4] &&
        symbol == bordState[8]){
      return true;
    }
    if (symbol == bordState[2] && symbol == bordState[4] &&
        symbol == bordState[6]){
      return true;
    }
    return false;
  }
}
