import 'package:flutter/material.dart';

class ButtomStyel extends StatelessWidget {
  String label;
  int index;
  Function onClicked;
   ButtomStyel({super.key,required this.index,required this.label,required this.onClicked,});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueGrey,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: () {onClicked(index);},
        child: Text(label, style: TextStyle(fontSize: 30, color: Colors.white)),
      ),
    );
  }
}
