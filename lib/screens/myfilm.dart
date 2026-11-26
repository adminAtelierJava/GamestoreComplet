import 'package:flutter/material.dart';
import 'package:testlistview/entite/film.dart';
import 'package:testlistview/screens/ajoutfilm.dart';
import 'package:testlistview/services/servicefilm.dart';
import 'package:testlistview/widget/card_film.dart';


class MyFilm extends StatefulWidget {
  const MyFilm({super.key});

  @override
  State<MyFilm> createState() => _MyFilmState();

}

class _MyFilmState extends State<MyFilm> {
  late Future<List<Film>> filmfutre;

  @override
  void initState(){
    super.initState();
    filmfutre=ServiceFilm.getAllMovies();
  }
  @override
  Widget build(BuildContext context) {
    var  listfilm=[Film(1,"FiFa 22","fifa.jpg","FIFA 22 est un jeu vidéo de simulation de football publié par Electronics Arts. Il s'agit du 29ᵉ volet de cette série FIFA. Il est sorti sur Microsoft Windows, Nintendo Switch, Play Station 4, PlayStation 5 et Google Stadia le 1ᵉʳ octobre",200),
      Film(2,"Resident Evil VIII","re8.jpg","Resident Evil Village, stylisé Resident Evil VII.I.age et connu au Japon sous le nom Biohazard Village",150),
      Film(3,"NFS ","nfs.jpg","Dans Need for Speed Heat, les limites de la légalité deviennent floues dès que le soleil amorce sa descente. Le jour, participez au Speedhunter Showdown, une série d’épreuves officielles qui vous permettra de gagner de quoi personnaliser votre flotte de voitures.",350),
      Film(4,"RDR 2 ","rdr2.jpg","En 1899 (soit douze ans avant les principaux événements de  Red Dead Redemption), à la suite d'un braquage qui a mal tourné dans la ville de Blackwater, la bande de Dutch van der Linde est traquée par les agents fédéraux et les chasseurs de primes",450),
      Film(5,"Devil May Cry","dmc5.jpg","Devil May Cry 5 est un jeu d’action de type hack’n slash joueur incarne l'un des trois personnages jouables selon le niveau, tous ayant des niveaux prédéfinis, bien que le choix du personnage joué soit donné au joueur lors de deux niveaux durant le jeu, chaque personnage ayant un style de jeu lui étant propre : le personnage principal Nero",200),
    ];
    return Scaffold(

        appBar: AppBar(title: Text("List film"),backgroundColor: Colors.red,),

       floatingActionButton: FloatingActionButton(onPressed: () async {
         final result=await Navigator.push(context, MaterialPageRoute(builder: (_)=>Ajoutfilm()));
         if(result==true){
           setState(() {
             filmfutre=ServiceFilm.getAllMovies();
           });
         }
       },
       child: const Icon(Icons.add,),backgroundColor: Colors.blue,
       ),
       body: FutureBuilder(future: filmfutre,
           builder: (context, snapshot) {
             final filmss=snapshot.data!;
             return ListView.builder(
               itemCount: snapshot.data!.length,
               itemBuilder: (context, index) {
               return CardFilm(filmss[index]);
             },);
           },),
       drawer: Drawer(
         child: ListView(

           children: [


             ListTile(title: Text("profil")),
             ListTile(title: Text("exit"),)
           ],
         ),
       ),

       // body: ListView.builder(itemCount: listfilm.length,
         // itemBuilder: (context, index) {
          //return CardFilm(listfilm[index]);
        //},)

        /*ListView.builder(
          itemCount: listfilm.length,
          itemBuilder: (context, index) {
            return CardFilm(listfilm[index]);
          },)
    )*/);
  }
}