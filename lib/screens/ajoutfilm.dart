import 'package:flutter/material.dart';
import 'package:testlistview/entite/film.dart';
import 'package:testlistview/services/servicefilm.dart';

class Ajoutfilm extends StatelessWidget {
  final _formkey = GlobalKey<FormState>();
  final nomCtrl = TextEditingController();
  final descrCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final imageCtrl = TextEditingController();

  Ajoutfilm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ajout Film"), backgroundColor: Colors.purple),
      body: Form(
        key: _formkey,
        child: ListView(
          children: [
            TextFormField(
              controller: nomCtrl,
              decoration: InputDecoration(labelText: 'title'),
              validator: (v) => v!.isEmpty ? 'Nom obligatoire ' : null,
            ),
            TextFormField(
              controller: descrCtrl,
              decoration: InputDecoration(labelText: 'description'),
              validator: (v) => v!.isEmpty ? 'description obligatoire ' : null,
            ),
            TextFormField(
              controller: priceCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'price'),
              validator: (v) => v!.isEmpty ? 'price obligatoire ' : null,
            ),
            TextFormField(
              controller: imageCtrl,
              decoration: InputDecoration(labelText: 'nom img'),
              validator: (v) => v!.isEmpty ? 'Nom image obligatoire ' : null,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                try {
                  Film f = Film(
                    0,
                    nomCtrl.text,
                    'http://192.168.100.73/img/imgcours/${imageCtrl.text}',
                    descrCtrl.text,
                    double.parse(priceCtrl.text),
                  );
                  await ServiceFilm.addFilm(f);
                  Navigator.pop(context, true);
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Erreure de l'ajout $e")),
                  );
                }
              },
              child: Text("Enregistrer"),
            ),
          ],
        ),
      ),
    );
  }
}
