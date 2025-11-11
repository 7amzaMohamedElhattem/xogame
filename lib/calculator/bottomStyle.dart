import 'package:flutter/material.dart';

class Bottomstyle extends StatelessWidget {
  String label;
  Function OnClick;
   Bottomstyle({required this.label,required this.OnClick, super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.black,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white30,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(80))

          ),
          onPressed: () {OnClick(label);},
          child: Text(
            label,
            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 30,color: Colors.white),
          ),
        ),
      ),
    );
  }
}
