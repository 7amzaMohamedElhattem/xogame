import 'package:flutter/material.dart';
import 'package:untitled5/scrool/card_item.dart';
import 'package:untitled5/scrool/card_model.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key}) {
    creatDumyData();
  }

  List<CardModel> cards = [];
  creatDumyData() {
    for (int i = 0; i < 20; i++) {
      cards.add(
        CardModel(imagePath: "assets/images/1.jpg", titel: "cars $i"),
      );
      cards.add(
        CardModel(imagePath: "assets/images/2.jpg", titel: "sport $i"),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        leading: Container(color: Colors.amber, child: Icon(Icons.abc_sharp)),

        backgroundColor: Colors.blue,

        title: Container(color: Colors.red, child: Text("hamza")),
        actions: [Icon(Icons.access_alarm)],
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,crossAxisSpacing: 1,
        ),
        itemBuilder: (context, index) {
          return CardItem(Cardmodel: cards[index]);
        },
      ),
    );
  }
}

//SingleChildScrollView(
//         child: Column(
//           children: cards.map((CardModel) {
//             return CardItem(Cardmodel: CardModel);
//           }).toList(),
//         ),
//       ),

// ListView.builder(
//         itemBuilder: (context, index) {
//           return CardItem(Cardmodel: cards[index]);
//         },
//         itemCount: cards.length,
//       ),
