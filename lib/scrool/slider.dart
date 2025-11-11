
import 'package:flutter/material.dart';

class Sliderr extends StatefulWidget {


  @override
  State<Sliderr> createState() => _SliderrState();
}

class _SliderrState extends State<Sliderr> {
  int index = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "Slider",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          Image.asset("assets/images/$index.jpg", height: 200,width:400,fit: BoxFit.fill),
          Row(
            children: [
              FloatingActionButton(
                onPressed: () {
                  if (index == 1) {
                    index=10;
                  }else{
                    index--;
                  }

                  setState(() {});
                },
                child: Icon(Icons.arrow_back_ios),
              ),
              Spacer(),
              FloatingActionButton(
                onPressed: () {
                  if (index == 10) {
                    index=1;
                  }else{
                    index++;
                  }

                  setState(() {});
                },
                child: Icon(Icons.arrow_forward_ios),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
