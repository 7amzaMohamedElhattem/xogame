import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:untitled5/scrool/card_model.dart';

class CardItem extends StatelessWidget {
  CardModel Cardmodel;
  CardItem({required this.Cardmodel, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.red,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Image.asset(Cardmodel.imagePath,fit: BoxFit.fill,height:220,),

          Container(
            color: Colors.blue,

            child: Text(
              Cardmodel.titel,
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
