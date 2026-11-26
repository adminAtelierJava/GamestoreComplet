import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:testlistview/entite/film.dart';
class ServiceFilm{

  static Future<List<Film>> getAllMovies() async
  {
    List<Film> films=[];
    Uri url=Uri.parse("http://192.168.100.73:8080/api/film");
    var reponse=await http.get(url);
    List<dynamic> data=jsonDecode(reponse.body);
    if(reponse.statusCode==200)
      {
        for(int i=0;i<data.length;i++)
          {
            Film f=Film(data[i]["id"], data[i]["title"], data[i]["image"], data[i]["description"], data[i]["price"]);
          films.add(f);
          }

      }
    
    return films;
  }
  static Future<void> addFilm(Film f) async{
    final reponse= await http.post(Uri.parse("http://192.168.100.73:8080/api/film"),headers: {'Content-type':'application/json'},body: json.encode(f.toJson()));

    if(reponse.statusCode!=200&&reponse.statusCode!=201)
      {
        throw Exception("Erreur Ajout Film");
      }

  }

}