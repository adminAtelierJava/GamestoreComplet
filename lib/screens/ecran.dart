import 'package:flutter/material.dart';

class Ecran extends StatelessWidget {
  const Ecran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

       appBar: AppBar(title: Text("premier exemple"),backgroundColor: Colors.purple,),
        body: Column(

children: [
Text("test 1"), Text("test 2")

],

        )
       
    );
  }
}