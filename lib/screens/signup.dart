import 'package:flutter/material.dart';
import 'package:testlistview/screens/bottomnavbar.dart';
import 'package:testlistview/screens/myfilm.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formkey=GlobalKey<FormState>();
  final userCtrl=TextEditingController();
  final passCtrl=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign'In"),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: Form(
        key: _formkey,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset("assets/minecraft.jpg", width: 250),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: userCtrl,
                decoration: InputDecoration(
                  label: Text("Username"),
                  suffixIcon: Icon(Icons.person_3_outlined),
                  hintText: "enter your name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if(value!.isEmpty){
                    return "Veuiller  entrer un texte";
                  }
              return null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: passCtrl,
                obscureText: true,
                decoration: InputDecoration(
                  label: Text("password"),
                  suffixIcon: Icon(Icons.password),
                  hintText: "enter your password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if(value!.isEmpty){
                    return "Veuiller  entrer un texte";
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 40,),
            ElevatedButton(onPressed: () {

              if(_formkey.currentState!.validate()&&userCtrl.text.contains("admin")&&passCtrl.text.contains("1234"))
                {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Bottomnavbar(),));
                }

            }, child: Text("login"))

          ],
        ),
      ),
    );
  }
}
