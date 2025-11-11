import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int num = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter"), backgroundColor: Colors.blue),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          num++;

          setState(() {});
        },
        backgroundColor: Colors.red,
        child: Icon(Icons.add, color: Colors.white, size: 33),
      ),
      body: Center(
        child: Text(
          "$num",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
