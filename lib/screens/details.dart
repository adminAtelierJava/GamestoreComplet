import 'package:flutter/material.dart';
import 'package:testlistview/entite/film.dart';
class Details extends StatefulWidget {
  Film film;

   Details(this.film);

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  int quantity=300;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.film.title),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(widget.film.nomimg, width: 250),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(child: Text(widget.film.description)),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(child: Text("price : ${widget.film.price}")),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(child: Text("quantity : ${quantity}")),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      quantity--;
                    });

                    print(quantity);
                  },
                  label: Text("acheter"),
                  icon: Icon(Icons.shopping_bag),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
