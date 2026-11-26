import 'package:flutter/material.dart';
import 'package:testlistview/screens/basket.dart';
import 'package:testlistview/screens/gamestore.dart';
import 'package:testlistview/screens/myfilm.dart';
class Bottomnavbar extends StatefulWidget {

   Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  var mcurrentIndex=0;

  List<Widget> pages=[MyFilm(),Gamestore(),Basket()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: pages[mcurrentIndex],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: mcurrentIndex,
          onTap: (value) {
            setState(() {
              mcurrentIndex=value;
            });
          },
          items:[
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined),label: "Film"),
        BottomNavigationBarItem(icon: Icon(Icons.bookmark_outline),label: "Store"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_bag),label: "Basket"),


      ]),
    );
  }
}
