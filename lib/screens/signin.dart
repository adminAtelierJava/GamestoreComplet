import 'package:flutter/material.dart';

class Signin extends StatelessWidget {
  GlobalKey<FormState> currentKey = GlobalKey();
  late String username, email, adresse, datedenaissance, password;

  Signin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign'In"),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: Form(
        key: currentKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset("assets/minecraft.jpg", width: 250),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    label: Text("Username"),
                    suffixIcon: Icon(Icons.person_3_outlined),
                    hintText: "enter your name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onSaved: (newValue) => username != newValue,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "le champs ne peut pas être vide";
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    label: Text("password"),
                    suffixIcon: Icon(Icons.password),
                    hintText: "enter your password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onSaved: (newValue) => password != newValue,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "le champs ne peut pas être vide";
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    label: Text("Email"),
                    suffixIcon: Icon(Icons.mail_outline),
                    hintText: "enter your email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onSaved: (newValue) => email != newValue,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "le champs ne peut pas être vide";
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    label: Text("Année de naissance"),
                    suffixIcon: Icon(Icons.calendar_view_week),
                    hintText: "enter your birthday",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onSaved: (newValue) => datedenaissance != newValue,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "le champs ne peut pas être vide";
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    label: Text("Adresse de facturation"),
                    suffixIcon: Icon(Icons.person_3_outlined),
                    hintText: "enter your adresse",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onSaved: (newValue) => adresse != newValue,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "le champs ne peut pas être vide";
                    }
                  },
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => {
                      if (currentKey.currentState!.validate())
                        {currentKey.currentState!.save(),
                        print("username :"+username+ "password :"+password +"date de nasissance"+datedenaissance+"email :"+email+" adresse :"+adresse)

                        },
                    },
                    child: Text("s'inscrire"),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(onPressed: () => {}, child: Text("Annuler")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
