import 'package:flutter/material.dart';
import 'package:testlistview/entite/film.dart';
import 'package:testlistview/screens/details.dart';

class CardFilm extends StatelessWidget {
  Film film;

  CardFilm(this.film);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context,MaterialPageRoute(builder: (context) => Details(film)));
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.network(
                film.nomimg,
                width: MediaQuery.of(context).size.width * 0.50,
                height: MediaQuery.of(context).size.height * 0.18,
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(film.title, style: TextStyle(fontSize: 20)),
                  Text(
                    "${film.price} TND",
                    style: TextStyle(fontSize: 20, )//fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}