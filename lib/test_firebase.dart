import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MaterialApp(
    home: TestFirebase(),
  ));
}

class TestFirebase extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  FirebaseFirestore db=FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () async {
        if(nameController.text.isNotEmpty){
          Map<String,dynamic> data={
            "name":nameController.text,
            "password":passwordController.text
          };
          await db.collection("students").doc().set(data);
          nameController.clear();
          passwordController.clear();
        }

      }),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(hintText: "Name"),
            ),

            TextField(
              controller: passwordController,
              decoration: InputDecoration(hintText: "Password"),
            ),
          ],
        ),
      ),
    );
  }
}
