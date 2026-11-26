import 'package:flutter/material.dart';
class Liststat extends StatelessWidget {
  const Liststat({super.key});

  @override
  Widget build(BuildContext context) {
    var listtit=["élément 1","élément 2","élément 3","élément 4"];
    var listsub=["sous élément 1","sous élément 2","sous élément 3","sous élément 4"];
    return Scaffold(

      appBar: AppBar(title: Text("list"),backgroundColor: Colors.purple,),
      body: ListView.builder(
        itemCount: listtit.length,
        itemBuilder: (context, index) {
        return  ListTile(title: Text(listtit[index]),subtitle: Text(listsub[index]));
      },)

      /*ListView(

        children: [
          ListTile(title: Text("élément 1"),subtitle: Text("sous élement1"),),
          ListTile(title: Text("élément 2"),subtitle: Text("sous élement2"),),
          ListTile(title: Text("élément 3"),subtitle: Text("sous élement3"),),
          ListTile(title: Text("élément 4"),subtitle: Text("sous élement4"),)

        ],
      ),*/
    );
  }
}
