// import 'package:flutter/material.dart';
// import 'package:carte_coud/Pages/Accueil.dart';
// import 'package:carte_coud/Pages/LoginPage.dart';


// void main() => runApp(MaterialApp(
//     initialRoute: '/',
//     routes: {
//       '/': (context) => Accueil(),
//     }
// ));

// class Accueil extends StatelessWidget {
//   get title => null;

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'MyPersonnel',
//       home: Welcome(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:carte_coud/Pages/Accueil.dart';
import 'package:carte_coud/Pages/LoginPage.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Carte Coud',
      initialRoute: '/',
      routes: {
        '/': (context) =>  Welcome(), // Welcome comme page d'accueil
        '/login': (context) =>  LoginPage(),
      },
    );
  }
}